From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Mon, 04 Dec 2023 21:45:14 +0000
Message-ID: <234287.rc1414542997@nixpkgs.nixlore.dev>
In-Reply-To: <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1414542997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,278 @@
> [...]
> +            name._env = "PRIVATEBIN_NAME";
> +            basepath = "https://privatebin.example.com/";
> +            fileupload = true;
> +            syntaxhighlightingtheme = "sons-of-obsidian";
> +            info = "This instance of PrivateBin is hosted on NixOS!";
> +            languageselection = true;
> +            icon = "none";
> +            cspheader = "default-src 'none'; base-uri 'self'; form-action 'none'; manifest-src 'self'; connect-src * blob:; script-src 'self' 'unsafe-eval'; style-src 'self'; font-src 'self'; frame-ancestors 'none'; img-src 'self' data: blob:; media-src blob:; object-src blob:; sandbox allow-same-origin allow-scripts allow-forms allow-popups allow-modals allow-downloads";

There is no upstream value we can just copy and enable?

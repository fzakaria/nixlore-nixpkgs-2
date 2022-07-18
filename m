From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 12:25:16 +0000
Message-ID: <181863.rc923313360@nixpkgs.nixlore.dev>
In-Reply-To: <181863.rc923294521@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.rc923294521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923313360
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  makeDesktopItem,
> +  makeWrapper,
> +  perl,
> +  unzip,
> +  webkitgtk,
> +  xorg,
> +  zlib,
> +}:

Okay, I will check for unused inputs.
But the formatting was done using alejandra, which I thought will be the standard for nixpkgs.
Or do you use another formatter?

From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] your-editor: init at 1203
Date: Mon, 25 Oct 2021 22:50:05 +0000
Message-ID: <142895.rc736021286@nixpkgs.nixlore.dev>
In-Reply-To: <142895.patch.14c8bf87430d@nixpkgs.nixlore.dev>
References: <142895@nixpkgs.nixlore.dev> <142895.patch.14c8bf87430d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142895#discussion_r736021286
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33118,6 +33118,8 @@ with pkgs;
>  
>    yapesdl = callPackage ../misc/emulators/yapesdl { };
>  
> +  your-editor = callPackage ../applications/editors/your-editor { };

please put it in the right section and sort it alphabetically, I would recommend looking at other packages under `pkgs/applications/editors`

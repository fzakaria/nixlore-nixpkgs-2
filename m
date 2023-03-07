From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisp-packages/manual-packages.nix: use self-scoped callPackage
Date: Tue, 07 Mar 2023 13:26:01 +0000
Message-ID: <219982.rc1127852698@nixpkgs.nixlore.dev>
In-Reply-To: <219982.patch.525aff3ab33a@nixpkgs.nixlore.dev>
References: <219982@nixpkgs.nixlore.dev> <219982.patch.525aff3ab33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219982#discussion_r1127852698
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -2,7 +2,7 @@
>  
>  self:
>  let
> -  inherit (pkgs) callPackage;
> +  inherit (self) callPackage;

Fine!

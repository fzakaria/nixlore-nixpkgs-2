From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs deps info
Date: Tue, 25 Apr 2023 11:16:03 +0000
Message-ID: <226870.rc1176367026@nixpkgs.nixlore.dev>
In-Reply-To: <226870.patch.47808af49502@nixpkgs.nixlore.dev>
References: <226870@nixpkgs.nixlore.dev> <226870.patch.47808af49502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226870#discussion_r1176367026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/test/with-packages.nix b/pkgs/applications/editors/emacs/test/with-packages.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +let
> +  # name of a package containing a .info file (bonus points if it has
> +  # no/few dependencies):
> +  emacsPackage = "dash";
> +  infoFile = "${emacsPackage}.info";
> +  emacsWithPackages =
> +    emacs.pkgs.withPackages (epkgs: [ epkgs.${emacsPackage} ]);

```suggestion
  emacsWithPackages = emacs.pkgs.withPackages (epkgs: [ epkgs.${emacsPackage} ]);
```

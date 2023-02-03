From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Fri, 03 Feb 2023 06:47:13 +0000
Message-ID: <213522.rc1095409285@nixpkgs.nixlore.dev>
In-Reply-To: <213522.rc1094628992@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev> <213522.rc1094628992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1095409285
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/deepin-pw-check/default.nix b/pkgs/desktops/deepin/go-package/deepin-pw-check/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +, libxcrypt
> +, gettext
> +, iniparser
> +, cracklib
> +, linux-pam
> +}:
> +
> +buildGoPackage rec {

deepin-pw-check don't supporting Go modules,  seems can't use buildGoModules

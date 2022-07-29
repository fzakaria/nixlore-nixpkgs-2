From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: unstable-2021-09-22 -> unstable-2022-07-01
Date: Fri, 29 Jul 2022 20:05:25 +0000
Message-ID: <182348.rc933583497@nixpkgs.nixlore.dev>
In-Reply-To: <182348.patch.8c3afe0978b0@nixpkgs.nixlore.dev>
References: <182348@nixpkgs.nixlore.dev> <182348.patch.8c3afe0978b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182348#discussion_r933583497
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
> @@ -1,50 +1,51 @@
> [...]
> +  nativeBuildInputs = [ qmake pkg-config qttools wrapQtAppsHook ];
>  
>    patches = [
> -    # Add support for QuaZip 1.x
>      (fetchpatch {
> -      url = "https://github.com/fritzing/fritzing-app/commit/ef83ebd9113266bb31b3604e3e9d0332bb48c999.patch";
> -      sha256 = "sha256-J43E6iBRIVbsuuo82gPk3Q7tyLhNkuuyYwtH8hUfcPU=";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/0001-Quick-Dirty-patch-to-allow-finding-quazip-qt5-on-Arc.patch?h=fritzing";

this url does not contain the commit hash so it might change in the future

From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Sun, 10 Jul 2022 19:31:06 +0000
Message-ID: <180931.rc917437274@nixpkgs.nixlore.dev>
In-Reply-To: <180931.patch.73a2a1c694b8@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.patch.73a2a1c694b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r917437274
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfs-tools-ng/default.nix b/pkgs/tools/filesystems/squashfs-tools-ng/default.nix
> @@ -21,17 +21,5 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ qyliss ];
>      platforms = platforms.unix;
> -

`utimensat` will be in the stdenv bump to 10.13, TODO?

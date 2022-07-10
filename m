From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Sun, 10 Jul 2022 19:30:29 +0000
Message-ID: <180931.rc917437190@nixpkgs.nixlore.dev>
In-Reply-To: <180931.patch.e408f094eddf@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.patch.e408f094eddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r917437190
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bupstash/default.nix b/pkgs/tools/backup/bupstash/default.nix
> @@ -28,10 +28,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://bupstash.io";
>      license = licenses.mit;
>      platforms = platforms.unix;
> -    # = note: Undefined symbols for architecture x86_64:

This looks like another one that might work with the stdenv bump to 10.13. Another TODO?

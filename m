From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Sun, 10 Jul 2022 19:28:43 +0000
Message-ID: <180931.rc917437063@nixpkgs.nixlore.dev>
In-Reply-To: <180931.patch.b6f49f880620@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.patch.b6f49f880620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r917437063
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/rustpython/default.nix b/pkgs/development/interpreters/python/rustpython/default.nix
> @@ -31,14 +41,5 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://rustpython.github.io";
>      license = licenses.mit;
>      maintainers = with maintainers; [ prusnak ];
> -

Maybe we can leave a TODO here to switch back away from the SDK when stdenv gets bumped to 10.13, if that is enough?

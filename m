From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pythonPackages.debugpy:_1.3.0_=E2=86=92_1.4.1?=
Date: Sat, 24 Jul 2021 17:09:11 +0000
Message-ID: <131357.rc676022650@nixpkgs.nixlore.dev>
In-Reply-To: <131357.patch.3786773dff5a@nixpkgs.nixlore.dev>
References: <131357@nixpkgs.nixlore.dev> <131357.patch.3786773dff5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131357#discussion_r676022650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -49,12 +49,6 @@ buildPythonPackage rec {
>      # To avoid this issue, debugpy should be installed using python.withPackages:
>      # python.withPackages (ps: with ps; [ debugpy ])
>      ./fix-test-pythonpath.patch
> -
> -    # Fix tests with flask>=2.0
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

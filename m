From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pythonPackages.debugpy:_1.3.0_=E2=86=92_1.4.1?=
Date: Sat, 24 Jul 2021 17:10:14 +0000
Message-ID: <131357.rc676022783@nixpkgs.nixlore.dev>
In-Reply-To: <131357.rc676022650@nixpkgs.nixlore.dev>
References: <131357@nixpkgs.nixlore.dev> <131357.rc676022650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131357#discussion_r676022783
X-GitHub-Login: kira-bruneau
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

Oh right, thanks! :slightly_smiling_face:

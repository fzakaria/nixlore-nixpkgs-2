From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yarl: 1.8.2 -> 1.9.2
Date: Fri, 30 Jun 2023 07:23:37 +0000
Message-ID: <234880.rc1247527996@nixpkgs.nixlore.dev>
In-Reply-To: <234880@nixpkgs.nixlore.dev>
References: <234880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234880#discussion_r1247527996
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
> @@ -82,6 +82,8 @@ buildPythonPackage rec {
>    disabledTestPaths = [
>      # ignore code linting tests
>      "tests/test_sourcecode.py"
> +    # fails since updating yarl from 1.8.2 to 1.9.2
> +    "tests/test_regr1.py"

(TODO: this might not belong here, looks like this is also an issue specific to running the tests under qemu)

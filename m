From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages: revert removal of `scandir` and `typing`
Date: Tue, 13 Dec 2022 04:30:29 +0000
Message-ID: <205808.rc1046649277@nixpkgs.nixlore.dev>
In-Reply-To: <205808.rc1046641497@nixpkgs.nixlore.dev>
References: <205808@nixpkgs.nixlore.dev> <205808.rc1046641497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205808#discussion_r1046649277
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/typing/default.nix b/pkgs/development/python2-modules/typing/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder, isPy3k, isPyPy, unittestCheckHook
> +, pythonAtLeast }:
> +
> +let
> +  testDir = if isPy3k then "src" else "python2";

I think it would be easier to leave this merge request as a revert, though unsure about that change would need to look into it.

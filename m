From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.translatepy: 2.2 -> 2.3
Date: Tue, 05 Apr 2022 21:07:09 +0000
Message-ID: <167158.rc843262288@nixpkgs.nixlore.dev>
In-Reply-To: <167158.patch.34829cd77c0e@nixpkgs.nixlore.dev>
References: <167158@nixpkgs.nixlore.dev> <167158.patch.34829cd77c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167158#discussion_r843262288
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safeio/default.nix b/pkgs/development/python-modules/safeio/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, fetchpatch }:

One input per line help in the future to keep the diffs better readable.

```suggestion
{ lib
, buildPythonPackage
, fetchFromGitHub
, fetchpatch
}:
```

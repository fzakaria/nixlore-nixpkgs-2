From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ical2orgpy: 0.4.0 -> 0.5
Date: Wed, 27 Sep 2023 16:35:49 +0000
Message-ID: <257379.rc1338898525@nixpkgs.nixlore.dev>
In-Reply-To: <257379.rc1338529162@nixpkgs.nixlore.dev>
References: <257379@nixpkgs.nixlore.dev> <257379.rc1338529162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257379#discussion_r1338898525
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ical2orgpy/default.nix b/pkgs/tools/misc/ical2orgpy/default.nix
> @@ -1,31 +1,41 @@
> -{ lib, python3Packages, fetchPypi, ... }:
> +{ lib
> +, python3

`python3` is preferred because we might eventually have to use `python3.override { packageOverrides = ... }`

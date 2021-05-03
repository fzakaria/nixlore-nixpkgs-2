From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Mon, 03 May 2021 19:40:02 +0000
Message-ID: <120525.rc625320568@nixpkgs.nixlore.dev>
In-Reply-To: <120525.rc623855425@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.rc623855425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r625320568
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
> @@ -1,21 +1,18 @@
> -{ fetchurl, python }:
> -assert python.pkgs.isPy27;
> +{ lib, fetchurl, python }:

Hmm, `python.libPrefix` is used in an argument to `patchelf`.

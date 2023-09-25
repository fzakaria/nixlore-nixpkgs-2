From: "anpandey" <anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 25 Sep 2023 00:45:11 +0000
Message-ID: <189950.rc1335284491@nixpkgs.nixlore.dev>
In-Reply-To: <189950.rc1286456350@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.rc1286456350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1335284491
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pywb/default.nix b/pkgs/tools/misc/pywb/default.nix
> @@ -0,0 +1,207 @@
> +{ lib, fetchFromGitHub, python39, stdenv }:

It shouldn't be a hard requirement.

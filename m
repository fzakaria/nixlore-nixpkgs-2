From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ledger: 3.2.1 -> 3.3.0
Date: Fri, 10 Feb 2023 12:17:22 +0000
Message-ID: <215289.rc1102697649@nixpkgs.nixlore.dev>
In-Reply-To: <215289.rc1100026575@nixpkgs.nixlore.dev>
References: <215289@nixpkgs.nixlore.dev> <215289.rc1100026575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215289#discussion_r1102697649
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -1,23 +1,24 @@
>  { stdenv, lib, fetchFromGitHub, cmake, boost, gmp, mpfr, libedit, python3
> -, fetchpatch, installShellFiles, texinfo, gnused, usePython ? true }:
> +, installShellFiles, texinfo, gnused, usePython ? false }:

I added the option `gpgmeSupport` to support gpg. Thanks!

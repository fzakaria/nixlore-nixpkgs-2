From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] glibc: 2.31 -> 2.32
Date: Sun, 23 Aug 2020 13:06:42 +0000
Message-ID: <95089.rc475217420@nixpkgs.nixlore.dev>
In-Reply-To: <95089.patch.7cb405279421@nixpkgs.nixlore.dev>
References: <95089@nixpkgs.nixlore.dev> <95089.patch.7cb405279421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95089#discussion_r475217420
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ntirpc/default.nix b/pkgs/development/libraries/ntirpc/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchFromGitHub, cmake
> -, krb5, liburcu , libtirpc

This unused `libtirpc` seems suspicious.  EDIT: I was reading too fast.

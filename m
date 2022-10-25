From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] arangodb: 3.4.8 -> 3.10.0
Date: Tue, 25 Oct 2022 18:29:14 +0000
Message-ID: <194670.rc1004836692@nixpkgs.nixlore.dev>
In-Reply-To: <194670.rc990655240@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev> <194670.rc990655240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670#discussion_r1004836692
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
> @@ -1,68 +1,60 @@
> [...]
> +, python3
> +, perl
> +, snappy
> +, lzo
> +, which
> +}:
> +
> +gcc10Stdenv.mkDerivation rec {

Oh! It's just my error! I thought I had checked the stdenv.cc version and apparently I didn't read closely enough.  I'll change this today :)

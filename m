From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] arangodb: 3.4.8 -> 3.10.0
Date: Wed, 12 Oct 2022 20:49:41 +0000
Message-ID: <194670.rc993883966@nixpkgs.nixlore.dev>
In-Reply-To: <194670.rc990655240@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev> <194670.rc990655240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670#discussion_r993883966
X-GitHub-Login: yorickvP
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

gcc10 seems to work, but the point is, why override it from gcc11, which is the default in nixpkgs?

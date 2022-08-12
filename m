From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] neo4j: 3.5.14 -> 4.4.8
Date: Fri, 12 Aug 2022 22:45:20 +0000
Message-ID: <179710.rc944917003@nixpkgs.nixlore.dev>
In-Reply-To: <179710.rc944916588@nixpkgs.nixlore.dev>
References: <179710@nixpkgs.nixlore.dev> <179710.rc944916588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179710#discussion_r944917003
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
> @@ -18,21 +16,27 @@ stdenv.mkDerivation rec {
> [...]
>      description = "A highly scalable, robust (fully ACID) native graph database";
> -    homepage = "http://www.neo4j.org/";
> +    homepage = "https://neo4j.com/";
>      license = licenses.gpl3;
> -
> -    maintainers = [ maintainers.offline ];
> -    platforms = lib.platforms.unix;
> +    maintainers = with maintainers; [ jonringer offline ];

but that can be another PR. Thanks for helping get this across a finish line

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j: 3.5.14 -> 4.1.1
Date: Wed, 04 Aug 2021 19:00:32 +0000
Message-ID: <98443.rc682881094@nixpkgs.nixlore.dev>
In-Reply-To: <98443.patch.2b97558c1f37@nixpkgs.nixlore.dev>
References: <98443@nixpkgs.nixlore.dev> <98443.patch.2b97558c1f37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98443#discussion_r682881094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
> @@ -1,39 +1,42 @@
> [...]
> +    $out/bin/neo4j-admin set-initial-password neo4j
>    '';
>  
> +  passthru.tests.nixos = nixosTests.neo4j;
> +
>    meta = with stdenv.lib; {
>      description = "A highly scalable, robust (fully ACID) native graph database";
>      homepage = "http://www.neo4j.org/";

```suggestion
    homepage = "https://neo4j.com/";
```

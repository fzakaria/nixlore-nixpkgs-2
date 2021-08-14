From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sat, 14 Aug 2021 23:01:27 +0000
Message-ID: <130857.rc689001840@nixpkgs.nixlore.dev>
In-Reply-To: <130857.patch.13522b74b200@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev> <130857.patch.13522b74b200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#discussion_r689001840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
> @@ -1,36 +1,47 @@
> [...]
>      done
> +
> +    runHook postInstall
>    '';
> 
>    meta = with lib; {
>      description = "A highly scalable, robust (fully ACID) native graph database";
>      homepage = "http://www.neo4j.org/";

```suggestion
    homepage = "https://www.neo4j.org/";
```

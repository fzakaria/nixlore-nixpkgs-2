From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Tue, 13 Jul 2021 22:02:52 +0000
Message-ID: <125350.rc669140348@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r669140348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    longDescription = ''
> +      TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge.
> +      TypeDB provides the knowledge engineering tools for developers to easily leverage the power of Knowledge Representation and Automated
> +      Reasoning when building complex systems. Ultimately, TypeDB serves as the knowledge-base foundation for intelligent systems.
> +    '';
> +    homepage = "https://www.grakn.ai/";
> +    license = licenses.gpl3Plus;
> +    platforms = lib.attrNames systems;

```suggestion
    platforms = attrNames systems;
```

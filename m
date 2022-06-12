From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cassandra: Convert option docs to markdown
Date: Sun, 12 Jun 2022 10:08:12 +0000
Message-ID: <177379.rc895147409@nixpkgs.nixlore.dev>
In-Reply-To: <177379.patch.fe11145ec9a7@nixpkgs.nixlore.dev>
References: <177379@nixpkgs.nixlore.dev> <177379.patch.fe11145ec9a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177379#discussion_r895147409
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
> @@ -354,21 +355,21 @@ in
> [...]
>          generation.
>  
>          The main trade-off for the young generation is that the larger it
>          is, the longer GC pause times will be. The shorter it is, the more
>          expensive GC will be (usually).
>  
> -        The example HEAP_NEWSIZE assumes a modern 8-core+ machine for decent pause
> +        The example `HEAP_NEWSIZE assumes` a modern 8-core+ machine for decent pause

```suggestion
        The example `HEAP_NEWSIZE` assumes a modern 8-core+ machine for decent pause
```

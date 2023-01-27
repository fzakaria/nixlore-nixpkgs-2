From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meta: replace predicates with pattern over elaborated platform
Date: Fri, 27 Jan 2023 10:56:54 +0000
Message-ID: <212939.rc1088827870@nixpkgs.nixlore.dev>
In-Reply-To: <212939.patch.435618d9b3d4@nixpkgs.nixlore.dev>
References: <212939@nixpkgs.nixlore.dev> <212939.patch.435618d9b3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212939#discussion_r1088827870
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -76,20 +76,19 @@ rec {
>  
>         1. (legacy) a system string.
>  
> -       2. (modern) a pattern for the platform `parsed` field.
> +       2. (modern) a pattern for the entire platform structure.
>  
> -       3. (functional) a predicate function returning a boolean.
> +       3. (modern) a pattern for the platform `parsed` field.

```suggestion
       3. (modern) a pattern for the platform `parsed` field (see `lib.systems.inspect.patterns`).
```

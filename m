From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 10:27:11 +0000
Message-ID: <209375.rc1069212873@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069212873
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -4,6 +4,10 @@ let
>  
>    inherit (builtins)
>      isString
> +    isPath
> +    isAttrs
> +    typeOf
> +    seq

```suggestion
    isPath
    isAttrs
    baseNameOf
    dirOf
    typeOf
    seq
```

While this is not strictly necessary, it makes unambiguous where that name comes from. I had to check in the repl that it was a builtin. Now you can `shift + #` or `shift + *` in vim and see where it comes from.

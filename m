From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fixup zig and waf hooks documentations
Date: Sun, 10 Sep 2023 15:53:37 +0000
Message-ID: <254388.rc1320792839@nixpkgs.nixlore.dev>
In-Reply-To: <254388.rc1320790941@nixpkgs.nixlore.dev>
References: <254388@nixpkgs.nixlore.dev> <254388.rc1320790941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254388#discussion_r1320792839
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md
> @@ -1,10 +1,10 @@
> [...]
> +# zig.hook {#zigHook}
>  
>  [Zig](https://ziglang.org/) is a general-purpose programming language and toolchain for maintaining robust, optimal and reusable software.
>  
>  In Nixpkgs, `zig.hook` overrides the default build, check and install phases.
>  
> -## Example code snippet {#example-code-snippet}
> +## Example code snippet {#zigHookExampleCodeSnippet}

The only camal cases in this file were introduced in #253921

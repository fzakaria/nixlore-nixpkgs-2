From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: let overrideAttrs accept attrset OR function
Date: Fri, 30 Jun 2023 20:46:01 +0000
Message-ID: <239005.rc1248272329@nixpkgs.nixlore.dev>
In-Reply-To: <239005.patch.0c9fb905cbaf@nixpkgs.nixlore.dev>
References: <239005@nixpkgs.nixlore.dev> <239005.patch.0c9fb905cbaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239005#discussion_r1248272329
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overrides.chapter.md b/doc/using/overrides.chapter.md
> @@ -36,22 +42,30 @@ In the first example, `pkgs.foo` is the result of a function call with some defa
> [...]
>  
> +```nix
> +helloWithDebug = pkgs.hello.overrideAttrs {
> +  separateDebugInfo = true;
> +};
> +```
> +
> +In the above example, the `separateDebugInfo` attribute is overridden to be true, thus building debug info for `helloWithDebug`. Function arguments can be omitted if there is no need to access previousAttrs or finalAttrs.

doc added

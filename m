From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs manual: add an alternative example in stdenv-separateDebugInfo
Date: Thu, 28 Sep 2023 17:16:35 +0000
Message-ID: <257861.rc1340458490@nixpkgs.nixlore.dev>
In-Reply-To: <257861.patch.fdf85e35662b@nixpkgs.nixlore.dev>
References: <257861@nixpkgs.nixlore.dev> <257861.patch.fdf85e35662b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257861#discussion_r1340458490
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -991,13 +991,45 @@ Hook executed at the end of the fixup phase.
> [...]
> +      pkgs.socat
> +    ];
> +
> +    shellHook = ''
> +      ${pkgs.lib.getBin pkgs.gdb}/bin/gdb ${pkgs.lib.getBin pkgs.socat}/bin/socat
> +    '';
> +  }
> +```

````suggestion
```
:::
````

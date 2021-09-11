From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 11 Sep 2021 10:38:58 +0000
Message-ID: <136489.rc706596327@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r706596327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -186,138 +187,141 @@ in {
> [...]
> +          # Configure the compiler using the $CC set by Nix at build time
> +          import strutils
> +          let cc = getEnv"CC"
> +          if cc.contains("gcc"):
> +            switch("cc", "gcc")
> +          elif cc.contains("clang"):
> +            switch("cc", "clang")
> +          WTF

```suggestion
          EOF
```

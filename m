From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 06 Apr 2023 19:06:16 +0000
Message-ID: <223664.rc1160157818@nixpkgs.nixlore.dev>
In-Reply-To: <223664.patch.13c47d64aa7b@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.patch.13c47d64aa7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1160157818
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -25,17 +25,19 @@
>    builtins.head optLevels
>  , faiss # To run demos in the tests
>  , runCommand
> -}:
> +}@inputs:

```suggestion
}:
```

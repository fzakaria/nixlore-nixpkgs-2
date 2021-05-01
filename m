From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Sat, 01 May 2021 17:18:27 +0000
Message-ID: <121015.rc624538564@nixpkgs.nixlore.dev>
In-Reply-To: <121015.rc622705621@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.rc622705621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r624538564
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -77,7 +77,7 @@ where the builder can do anything it wants, but typically starts with
>  source $stdenv/setup
>  ```
>  
> -to let `stdenv` set up the environment (e.g., process the `buildInputs`). If you want, you can still use `stdenv`’s generic builder:
> +to let `stdenv` set up the environment (e.g., set an empty `PATH`, process the `buildInputs`). If you want, you can still use `stdenv`’s generic builder:

```suggestion
to let `stdenv` set up the environment (e.g. by resetting `PATH` and populating it from `buildInputs`). If you want, you can still use `stdenv`’s generic builder:
```
Better?

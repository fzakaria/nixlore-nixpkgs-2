From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotNet: don't pin openssl_1_1
Date: Mon, 06 Feb 2023 10:07:12 +0000
Message-ID: <214843.rc1097175903@nixpkgs.nixlore.dev>
In-Reply-To: <214843.patch.47e7025ad08f@nixpkgs.nixlore.dev>
References: <214843@nixpkgs.nixlore.dev> <214843.patch.47e7025ad08f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214843#discussion_r1097175903
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -15,7 +15,7 @@ assert if type == "sdk" then packages != null else true;
>  , autoPatchelfHook
>  , makeWrapper
>  , libunwind
> -, openssl_1_1
> +, openssl

```suggestion
```
This argument is now unused.

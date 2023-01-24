From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfstudio: remove libgccjit dependency
Date: Tue, 24 Jan 2023 07:41:49 +0000
Message-ID: <211334.rc1084898676@nixpkgs.nixlore.dev>
In-Reply-To: <211334.patch.210852bd518f@nixpkgs.nixlore.dev>
References: <211334@nixpkgs.nixlore.dev> <211334.patch.210852bd518f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211334#discussion_r1084898676
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -8,10 +8,12 @@
> [...]
> -{ program ? "pdfstudio"
> +{ lib
> +, stdenv
> +, program ? "pdfstudio"
>  , year ? "2022"
>  , fetchurl
> -, libgccjit
> +, gcc

```suggestion
```

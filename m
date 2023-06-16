From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codon: 0.15.5 -> 0.16.1
Date: Fri, 16 Jun 2023 09:42:18 +0000
Message-ID: <226125.rc1232028538@nixpkgs.nixlore.dev>
In-Reply-To: <226125.patch.927290d2a65d@nixpkgs.nixlore.dev>
References: <226125@nixpkgs.nixlore.dev> <226125.patch.927290d2a65d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226125#discussion_r1232028538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
> @@ -88,7 +86,12 @@ let
> [...]
> -    outputHash = "sha256-a1zGSpbMjfQBrcgW/aiIdKX8+uI3p/S9pgZjHe2HtWs=";
> +    outputHash =
> +      if stdenv.hostPlatform.isDarwin then
> +        "sha256-KfemYV42xBAhsPbwTkzdc3GxCVHiWRbyUZORPWxx4vg="
> +      else
> +        "sha256-a1zGSpbMjfQBrcgW/aiIdKX8+uI3p/S9pgZjHe2HtWs=";
> +
>      outputHashAlgo = "sha256";

```suggestion
```
no longer required with sri

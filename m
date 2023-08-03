From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Thu, 03 Aug 2023 07:14:17 +0000
Message-ID: <237892.rc1282752165@nixpkgs.nixlore.dev>
In-Reply-To: <237892.patch.e85228766cff@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev> <237892.patch.e85228766cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#discussion_r1282752165
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    cmake
> +    freetype
> +    gcc
> +    git
> +    gnumake
> +    libffi
> +    libuuid
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```

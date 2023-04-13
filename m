From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Thu, 13 Apr 2023 17:08:44 +0000
Message-ID: <225401.rc1165814726@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163267384@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163267384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1165814726
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,106 @@
> [...]
> +      mkdir -p $out
> +      cp -ar ${vendorDir} $out/
> +
> +      runHook postInstall
> +    '';
> +
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";

I tried once again...

![image](https://user-images.githubusercontent.com/252042/231833828-b4b55153-e0b0-494e-82e6-38a71421fc09.png)

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dm-sans: init at 1.002
Date: Wed, 26 Oct 2022 20:30:18 +0000
Message-ID: <194771.rc1006158546@nixpkgs.nixlore.dev>
In-Reply-To: <194771.patch.6054e49c0228@nixpkgs.nixlore.dev>
References: <194771@nixpkgs.nixlore.dev> <194771.patch.6054e49c0228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194771#discussion_r1006158546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dm-sans/default.nix b/pkgs/data/fonts/dm-sans/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchzip }:
> +
> +fetchzip rec {
> +  pname = "dm-sans";
> +  version = "1.002";
> +  # stripRoot = false;

```suggestion
```

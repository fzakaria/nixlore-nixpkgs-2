From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Tue, 17 May 2022 21:32:35 +0000
Message-ID: <171577.rc875278275@nixpkgs.nixlore.dev>
In-Reply-To: <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r875278275
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/driver.nix b/pkgs/development/python-modules/playwright/driver.nix
> @@ -0,0 +1,37 @@
> [...]
> +    };
> +    sha256 = selectSystem {
> +        x86_64-linux = "sha256-jHsxZMch8FNRgMvoLNJEgRWCbufe5SgD6WX6CPq9wgg=";
> +        aarch64-linux = "sha256-XHiKYQHVcRPWa2fIfBr7k8Vu6vFz2x4N9j/pU4Y3g0s=";
> +        x86_64-darwin = "sha256-SbyAsIO2lUiS8HUu6ddVIMIi6E0mm3w9SzInaGyH4Ws=";
> +        aarch64-darwin = "sha256-SeEhB4cq4vo6sT1DiuBj339HGKkMK8erzY3vIjs95oQ=";
> +    };
> +    in

`nixpkgs-fmt`, and perhaps move this to L5 for more readability at the cost of scope correctness? It's weird to see a `src` attr this big, call's yours though.

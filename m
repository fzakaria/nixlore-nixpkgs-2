From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programmer-calculator: init at 2.1
Date: Fri, 18 Jun 2021 15:55:26 +0000
Message-ID: <127355.rc654537325@nixpkgs.nixlore.dev>
In-Reply-To: <127355.patch.11b44aaa1153@nixpkgs.nixlore.dev>
References: <127355@nixpkgs.nixlore.dev> <127355.patch.11b44aaa1153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127355#discussion_r654537325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/programmer-calculator/default.nix b/pkgs/applications/science/math/programmer-calculator/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A terminal calculator for programmers";
> +    longDescription = ''
> +      Terminal calculator made for programmers working with multiple number
> +      representations, sizes, and overall close to the bits
> +    '';
> +    homepage = "http://alt-romes.github.io/programmer-calculator";

```suggestion
    homepage = "https://alt-romes.github.io/programmer-calculator";
```

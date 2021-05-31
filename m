From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xtensor-python: init at 0.25.1
Date: Mon, 31 May 2021 09:51:51 +0000
Message-ID: <124278.rc642366545@nixpkgs.nixlore.dev>
In-Reply-To: <124278.r672151556@nixpkgs.nixlore.dev>
References: <124278@nixpkgs.nixlore.dev> <124278.r672151556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124278#discussion_r642366545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xtensor/default.nix b/pkgs/development/libraries/xtensor/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  doCheck = true;
> +  checkInputs = [ gtest xsimd ];
> +  checkTarget = "xtest";
> +
> +  meta = with lib; {
> +    description =
> +      "Multi-dimensional arrays with broadcasting and lazy computing";

```suggestion
    description = "Multi-dimensional arrays with broadcasting and lazy computing";
```

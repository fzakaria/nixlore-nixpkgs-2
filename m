From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 18:01:14 +0000
Message-ID: <191532.rc973612522@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.6a1359e4a236@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.6a1359e4a236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973612522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/common.nix b/pkgs/applications/misc/tandoor-recipes/common.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "TandoorRecipes";
> +    repo = "recipes";
> +    rev = version;
> +    sha256 = srcSha256;
> +  };
> +

```suggestion

{
  version = "1.3.3";

  src = fetchFromGitHub {
    owner = "TandoorRecipes";
    repo = "recipes";
    rev = version;
    sha256 = "sha256-hnTDwnVTvVxSVzwUYBHBJpMqsvl/o011nkddYSJQQdQ=";
  };

  yarnSha256 = "sha256-HnFCz+okFqLddxyQ56NPVmW6Z/mFqVe/7Ihp+Mol12I=";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:59:01 +0000
Message-ID: <191532.rc973612300@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973612300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +    (fetchpatch {
> +      name = "fix-markdown-4.2-incompatibility";
> +      url = "https://patch-diff.githubusercontent.com/raw/TandoorRecipes/recipes/pull/2044.patch";
> +      sha256 = "sha256-ADOecrv2lnCvZKrbHBwV+dmBZ5JNym116ZUyO4/qKDU=";
> +    })
> +  ];
> +
> +  propagatedBuildInputs = with python.pkgs.pythonPackages; [

```suggestion
  propagatedBuildInputs = with python.pkgs; [
```

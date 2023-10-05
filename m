From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactphysics3d: init at 0.9.0
Date: Thu, 05 Oct 2023 18:00:39 +0000
Message-ID: <258555.rc1347796075@nixpkgs.nixlore.dev>
In-Reply-To: <258555.r1660432160@nixpkgs.nixlore.dev>
References: <258555@nixpkgs.nixlore.dev> <258555.r1660432160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258555#discussion_r1347796075
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/reactphysics3d/default.nix b/pkgs/development/libraries/reactphysics3d/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "reactphysics3d";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "DanielChappuis";
> +    repo = "reactphysics3d";
> +    rev = "v${version}";
> +    sha256 = "sha256-AUdsUXsygsGfS8H+AHEV1fSrrX7zGmfsaTONYUG3zqk=";

```suggestion
    hash = "sha256-AUdsUXsygsGfS8H+AHEV1fSrrX7zGmfsaTONYUG3zqk=";
```

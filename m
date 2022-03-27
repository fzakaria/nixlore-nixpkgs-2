From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.osc-lib: 2.5.0 -> unstable-2022-03-09
Date: Sun, 27 Mar 2022 22:39:05 +0000
Message-ID: <166008.rc835972780@nixpkgs.nixlore.dev>
In-Reply-To: <166008.patch.f4182075ff29@nixpkgs.nixlore.dev>
References: <166008@nixpkgs.nixlore.dev> <166008.patch.f4182075ff29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166008#discussion_r835972780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
> @@ -13,13 +13,18 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "openstack";
> +    repo = "osc-lib";
> +    rev = "65c73fd5030276e34f3d52c03ddb9d27cd8ec6f5";
> +    sha256 = "sha256-CLE9lrMMlvVrihe+N4wvIKe8t9IZ1TpHHVdn2dnvAOI=";
>    };
>  
> +  # fake version to make pbr happy...

```suggestion
  # fake version to make pbr.packaging happy and not reject it...
```

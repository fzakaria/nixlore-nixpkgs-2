From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passky-desktop: init at 5.0.0
Date: Sun, 05 Dec 2021 05:21:20 +0000
Message-ID: <148161.rc762512380@nixpkgs.nixlore.dev>
In-Reply-To: <148161.patch.6106be44f8f9@nixpkgs.nixlore.dev>
References: <148161@nixpkgs.nixlore.dev> <148161.patch.6106be44f8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148161#discussion_r762512380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passky-desktop/default.nix b/pkgs/applications/misc/passky-desktop/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      sha256 = "19sy9y2bcxrf10ifszinh4yn32q3032h3d1qxm046zffzl069807";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/Rabbit-Company/Passky-Desktop/releases/download/v${version}/Passky-${version}.dmg";
> +      sha256 = "sha256-lclJOaYe+2XeKhJb2WcOAzjBMzK3YEmlS4rXuRUJYU0=";
> +    };
> +  };
> +  src = srcs.${stdenv.hostPlatform.system};

Missing or throw unsupported system.

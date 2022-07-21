From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zk: 0.9.0 -> 0.11.1
Date: Thu, 21 Jul 2022 11:55:07 +0000
Message-ID: <182295.rc926584935@nixpkgs.nixlore.dev>
In-Reply-To: <182295.patch.9786fb4cc7d9@nixpkgs.nixlore.dev>
References: <182295@nixpkgs.nixlore.dev> <182295.patch.9786fb4cc7d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182295#discussion_r926584935
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "sha256-AXKIi70evf581lMwfbfxm8hFCzsnhKRQgnIEZQFS75A=";
> +    sha256 = "sha256-30Vw6RGREg/ULS+eNExulHNOsOssMjXE+/tuRBQ17kI=";
>    };
>  
> -  vendorSha256 = "sha256-m7QGv8Vx776TsN7QHXtO+yl3U1D573UMZVyg1B4UeIk=";
> +  vendorSha256 = "sha256-11GzI3aEhKKTiULoWq9uIc66E3YCrW/HJQUYXRhCaek=";
>  
>    doCheck = false;

Is `icu` still needed? https://github.com/mickael-menu/zk/releases/tag/v0.10.1

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Tue, 01 Jun 2021 09:11:17 +0000
Message-ID: <125156.rc642925351@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r642925351
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/plasma-camera/default.nix b/pkgs/applications/graphics/plasma-camera/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "d09ec725a6e89128d72c2c58d1a433744a867733";
> +    sha256 = "082j4xvbx1y7glziwsc3zlvgixhs7pnfbac9lqjdn0kjibycy12b";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    wrapGAppsHook

This will double wrap. Better add to `qtWrapperArgs`.

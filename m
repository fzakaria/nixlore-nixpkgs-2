From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mediapipe: init at 0.8.6
Date: Fri, 27 Aug 2021 03:20:33 +0000
Message-ID: <132275.rc697124573@nixpkgs.nixlore.dev>
In-Reply-To: <132275.patch.b287c95e0b50@nixpkgs.nixlore.dev>
References: <132275@nixpkgs.nixlore.dev> <132275.patch.b287c95e0b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132275#discussion_r697124573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      platform = "macosx_10_15_x86_64";
> +      sha256 = "00jhkhna1296y39p7dc3wkmv1v00ay8why7ay5q7drav0z8b7s00";
> +    };
> +    "x86_64-darwin"."cp39" = {
> +      platform = "macosx_10_15_x86_64";
> +      sha256 = "08g0m4x32a3k5y6ncpw31zff7axdkpnrziizib4jkqqwd3i41kxg";
> +    };
> +  }.${stdenv.system}.${pyInterpreterVersion});

We should add a or throw unsupported system here otherwise we can break eval on other platforms.

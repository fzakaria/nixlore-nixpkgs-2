From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra 6 : init at 6-0-598-0
Date: Fri, 14 Aug 2020 20:30:54 +0000
Message-ID: <95422.rc470851635@nixpkgs.nixlore.dev>
In-Reply-To: <95422.patch.c5c62a2bb0a1@nixpkgs.nixlore.dev>
References: <95422@nixpkgs.nixlore.dev> <95422.patch.c5c62a2bb0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95422#discussion_r470851635
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25839,6 +25839,7 @@ in
>    gap-full = lowPrio (gap.override { packageSet = "full"; });
>  
>    geogebra = callPackage ../applications/science/math/geogebra { };
> +  geogebra-6 = callPackage ../applications/science/math/geogebra/geogebra_6.nix { };

I'd prefer to name this `geogebra6` (to be consistent with e.g. `python3` etc.)

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra 6 : init at 6-0-598-0
Date: Sat, 15 Aug 2020 21:50:11 +0000
Message-ID: <95422.rc471037184@nixpkgs.nixlore.dev>
In-Reply-To: <95422.patch.c5c62a2bb0a1@nixpkgs.nixlore.dev>
References: <95422@nixpkgs.nixlore.dev> <95422.patch.c5c62a2bb0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95422#discussion_r471037184
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25839,6 +25839,7 @@ in
>    gap-full = lowPrio (gap.override { packageSet = "full"; });
>  
>    geogebra = callPackage ../applications/science/math/geogebra { };
> +  geogebra-6 = callPackage ../applications/science/math/geogebra/geogebra6.nix { };

I was actually talking about the package attr-name that should be `geogebra6`.

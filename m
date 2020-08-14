From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra 6 : init at 6-0-598-0
Date: Fri, 14 Aug 2020 12:40:31 +0000
Message-ID: <95422.rc470599040@nixpkgs.nixlore.dev>
In-Reply-To: <95422.patch.c5c62a2bb0a1@nixpkgs.nixlore.dev>
References: <95422@nixpkgs.nixlore.dev> <95422.patch.c5c62a2bb0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95422#discussion_r470599040
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25838,7 +25838,8 @@ in
>  
>    gap-full = lowPrio (gap.override { packageSet = "full"; });
>  
> -  geogebra = callPackage ../applications/science/math/geogebra { };
> +  geogebra = callPackage ../applications/science/math/geogebra { };

Remove trailing space
```suggestion
  geogebra = callPackage ../applications/science/math/geogebra { };
```

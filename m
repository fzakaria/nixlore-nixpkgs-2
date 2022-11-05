From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3 -> 4.1.1
Date: Sat, 05 Nov 2022 21:35:53 +0000
Message-ID: <192148.rc1014729659@nixpkgs.nixlore.dev>
In-Reply-To: <192148.patch.68ef099f5343@nixpkgs.nixlore.dev>
References: <192148@nixpkgs.nixlore.dev> <192148.patch.68ef099f5343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192148#discussion_r1014729659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,78 @@
> [...]
>  
>    installPhase = ''
>      mkdir $out
> -    cp -dpR build/linux/work $out/${pname}
> -
> +    cp -dpr build/linux/work $out/${pname}
>      rmdir $out/${pname}/java
>      ln -s ${jdk} $out/${pname}/java

Why $out/$pname ? Can we use something more FHS like?

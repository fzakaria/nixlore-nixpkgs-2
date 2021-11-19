From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package updates
Date: Fri, 19 Nov 2021 12:15:20 +0000
Message-ID: <146535.rc753143439@nixpkgs.nixlore.dev>
In-Reply-To: <146535.patch.0d38cca78a57@nixpkgs.nixlore.dev>
References: <146535@nixpkgs.nixlore.dev> <146535.patch.0d38cca78a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146535#discussion_r753143439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/stella/default.nix b/pkgs/misc/emulators/stella/default.nix
> @@ -7,19 +7,22 @@
> [...]
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ SDL2 ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
>  
> -  enableParallelBuilding = true;

Why did you disable enableParallelBuilding?

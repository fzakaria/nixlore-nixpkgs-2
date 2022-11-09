From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseprite-unfree: 1.2.16.3 -> 1.2.40 and drop the free version
Date: Wed, 09 Nov 2022 09:35:30 +0000
Message-ID: <200202.rc1017688458@nixpkgs.nixlore.dev>
In-Reply-To: <200202.rc1016979347@nixpkgs.nixlore.dev>
References: <200202@nixpkgs.nixlore.dev> <200202.rc1016979347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200202#discussion_r1017688458
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27294,7 +27294,7 @@ with pkgs;
>    asap = callPackage ../tools/audio/asap { };
>  
>    aseprite = callPackage ../applications/editors/aseprite { };
> -  aseprite-unfree = aseprite.override { unfree = true; };
> +  aseprite-unfree = aseprite; # backwards compatibility

I can still do that, it doesn't seem like a terrible idea?

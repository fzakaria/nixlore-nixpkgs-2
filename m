From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseprite-unfree: 1.2.16.3 -> 1.2.40 and drop the free version
Date: Fri, 11 Nov 2022 10:39:15 +0000
Message-ID: <200202.rc1020098979@nixpkgs.nixlore.dev>
In-Reply-To: <200202.rc1016979347@nixpkgs.nixlore.dev>
References: <200202@nixpkgs.nixlore.dev> <200202.rc1016979347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200202#discussion_r1020098979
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

I went ahead and moved the alias to top-level/aliases.nix and also added release notes

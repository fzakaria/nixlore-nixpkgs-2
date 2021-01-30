From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armagetronad: 0.2.8.3.5 -> 0.2.9.1.0
Date: Sat, 30 Jan 2021 20:51:00 +0000
Message-ID: <111273.rc567313019@nixpkgs.nixlore.dev>
In-Reply-To: <111273.rc567261316@nixpkgs.nixlore.dev>
References: <111273@nixpkgs.nixlore.dev> <111273.rc567261316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111273#discussion_r567313019
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26248,6 +26248,8 @@ in
>  
>    armagetronad = callPackage ../games/armagetronad { };
>  
> +  armagetronad-dedicated = callPackage ../games/armagetronad { dedicatedServer = true; };

Hmm, the compiled binary is called armagetronad-dedicated. I was going for consistency with that.

From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Sun, 05 Nov 2023 16:22:49 +0000
Message-ID: <255023.rc1382604814@nixpkgs.nixlore.dev>
In-Reply-To: <255023.rc1382407943@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.rc1382407943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1382604814
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27393,6 +27393,10 @@ with pkgs;
>      buildGoModule = buildGo121Module;
>    };
>  
> +  tailscale-nginx-auth = callPackage ../by-name/ta/tailscale-nginx-auth/package.nix {
> +    buildGoModule = buildGo121Module;

Yes

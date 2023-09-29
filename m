From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init module
Date: Fri, 29 Sep 2023 19:34:29 +0000
Message-ID: <258012.rc1341731964@nixpkgs.nixlore.dev>
In-Reply-To: <258012.rc1341723391@nixpkgs.nixlore.dev>
References: <258012@nixpkgs.nixlore.dev> <258012.rc1341723391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258012#discussion_r1341731964
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,90 @@
> [...]
> +        type = types.str;
> +      };
> +
> +      openFirewall = mkOption {
> +        description = "Open ports in the firewall for the Audiobookshelf web interface.";
> +        default = false;
> +        type = types.bool;
> +      };

It would still be helpful for beginners. I wouldn't know this line by heart, and I'm not even a beginner anymore (I hope). Some [reverse proxy settings on github](https://github.com/advplyr/audiobookshelf#nginx-reverse-proxy) look sort of straightforward, but I'm still unsure whether you could fit them on a line readably.

Also a reverse proxy setup might include further options like a domain name, or SSL.

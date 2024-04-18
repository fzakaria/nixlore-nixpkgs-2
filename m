From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Thu, 18 Apr 2024 12:06:09 +0000
Message-ID: <247118.rc1570596820@nixpkgs.nixlore.dev>
In-Reply-To: <247118.patch.6e480a8ae84b@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.patch.6e480a8ae84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1570596820
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbird-dashboard/package.nix b/pkgs/by-name/ne/netbird-dashboard/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-GJ2G/7OO3YpEGwu/S87rKEHxwVq3upBfBx09uQHQce0=";
> +  };
> +
> +  npmDepsHash = "sha256-ts3UuThIMf+wwSr3DpZ+k1i9RnHi/ltvhD/7lomVxQk=";
> +  npmFlags = [ "--legacy-peer-deps" ];
> +
> +  patches = [ ./01-inter.patch ];

Can we have an issue for this patch to upstream and explain our needs?

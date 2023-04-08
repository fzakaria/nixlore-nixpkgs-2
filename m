From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 4.5.8 -> 4.6.0
Date: Sat, 08 Apr 2023 19:28:50 +0000
Message-ID: <225326.rc1161148912@nixpkgs.nixlore.dev>
In-Reply-To: <225326.rc1161146770@nixpkgs.nixlore.dev>
References: <225326@nixpkgs.nixlore.dev> <225326.rc1161146770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225326#discussion_r1161148912
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
> @@ -13,32 +13,30 @@
> [...]
>      rev = version;
> -    hash = "sha256-6AitRpyLIq5by9/rXdIC8AChMVKZmR1Eo5GTo+DtGhc=";
> +    hash = "sha256-QXRUi/CiJTG04Kv/p3PWVloPIguLyfFQoiY6tCQIF/M=";
>    };
>  
>    cargoLock = {
> -    lockFile = ./Cargo.lock;
> +    lockFile = "${src}/Cargo.lock";

Ah, okay, I'll revert that and update the vendored lockfile then.

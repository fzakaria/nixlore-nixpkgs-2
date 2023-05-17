From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-webkit-debug-proxy: init at 1.9.0
Date: Wed, 17 May 2023 10:36:08 +0000
Message-ID: <232212.rc1196290069@nixpkgs.nixlore.dev>
In-Reply-To: <232212.rc1195039700@nixpkgs.nixlore.dev>
References: <232212@nixpkgs.nixlore.dev> <232212.rc1195039700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232212#discussion_r1196290069
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix b/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, libusb1
> +, libplist
> +, libtool
> +, openssl
> +, pkg-config
> +}:
> +
> +with lib;

Jup that's fine :D

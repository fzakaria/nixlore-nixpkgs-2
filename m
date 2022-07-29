From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Fri, 29 Jul 2022 13:59:07 +0000
Message-ID: <183099.rc933303387@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc933220166@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc933220166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r933303387
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbsio/default.nix b/pkgs/development/libraries/libusbsio/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  postPatch = ''
> +    rm -r bin/*
> +  '';
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    libusb
> +    systemd.dev # libudev

Thanks, I didn’t know that.

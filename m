From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: build missing bluetooth utilities
Date: Sun, 15 Aug 2021 09:10:39 +0000
Message-ID: <134126.rc689057888@nixpkgs.nixlore.dev>
In-Reply-To: <134126.patch.f1bb34f38064@nixpkgs.nixlore.dev>
References: <134126@nixpkgs.nixlore.dev> <134126.patch.f1bb34f38064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134126#discussion_r689057888
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -73,10 +73,16 @@ in stdenv.mkDerivation rec {
> [...]
> -    "--enable-midi"
>      "--enable-nfc"
>      "--enable-sap"
>      "--enable-sixaxis"
> +    "--enable-midi"
> +    "--enable-btpclient"
> +    "--enable-experimental"
> +    "--enable-deprecated"

I'm not familiar with the upstream project, but asking for experimental and deprecated features in the nixpkgs package by default doesn't sound that good to me.

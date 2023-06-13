From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironwail: init at 0.7.0
Date: Tue, 13 Jun 2023 13:01:02 +0000
Message-ID: <237506.rc1228094618@nixpkgs.nixlore.dev>
In-Reply-To: <237506.rc1227897702@nixpkgs.nixlore.dev>
References: <237506@nixpkgs.nixlore.dev> <237506.rc1227897702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237506#discussion_r1228094618
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ironwail/default.nix b/pkgs/games/ironwail/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    copyDesktopItems
> +    pkg-config
> +    vulkan-headers
> +  ];
> +
> +  buildInputs = [
> +    gzip libvorbis libmad flac curl libopus opusfile libogg
> +    libxmp vulkan-loader SDL2

You're correct, I've moved them now. I suspect this also applies to the quakespasm derivation, as this is more or less inspired of that.

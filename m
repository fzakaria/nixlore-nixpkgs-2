From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Fri, 01 Sep 2023 09:20:44 +0000
Message-ID: <238392.rc1312792777@nixpkgs.nixlore.dev>
In-Reply-To: <238392.rc1311541209@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.rc1311541209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1312792777
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  buildInputs = [
> +    SDL2
> +    libopus
> +    freetype
> +    fontconfig
> +  ];
> +
> +  wafConfigureFlags = [ "-P" "-T release" ]

I suppose. I've always preferred using short flags, but I did as you asked

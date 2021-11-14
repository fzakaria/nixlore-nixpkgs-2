From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 14 Nov 2021 12:08:07 +0000
Message-ID: <131891.rc748844897@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc746792158@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc746792158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r748844897
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/makeicns/default.nix b/pkgs/applications/graphics/makeicns/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ./patch-IconFamily.m.diff
> +    ./Makefile.patch
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D makeicns $out/bin/makeicns

Fixed.  Thanks for the suggestion!

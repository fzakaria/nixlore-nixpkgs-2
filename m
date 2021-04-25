From: "sophrosyne97" <sophrosyne97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsyn: init at 1.8.7
Date: Sun, 25 Apr 2021 00:19:44 +0000
Message-ID: <120128.rc619727027@nixpkgs.nixlore.dev>
In-Reply-To: <120128.rc618008449@nixpkgs.nixlore.dev>
References: <120128@nixpkgs.nixlore.dev> <120128.rc618008449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120128#discussion_r619727027
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/termsyn/default.nix b/pkgs/data/fonts/termsyn/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ mkfontscale ];
> +
> +  installPhase = ''
> +    install -m 644 -D *.pcf -t "$out/share/fonts/local"
> +    install -m 644 -D *.psfu -t "$out/share/kbd/consolefonts"
> +    mkfontdir "$out/share/fonts/local"

Ah I understand now, thanks. I've updated the commit to do so.

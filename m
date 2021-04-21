From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 17:02:01 +0000
Message-ID: <120009.rc617726942@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc617714254@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc617714254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617726942
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    sha256 = "7e0301031a302dedbb4304a91249534f3d036f84a119170b8a9fe70bd57cff95";
> +  };
> +
> +  dontConfigure = true;
> +
> +  # * dparse2 is a "Temp fork for Python 2 support", but pdfminer requires
> +  # Python 3, so it's "fine" to leave dparse2 unpackaged and use the "normal"
> +  # version

I'm no Pythonista (and can't spare the brainpower at the moment), so I'll just open an issue apprising them of this.

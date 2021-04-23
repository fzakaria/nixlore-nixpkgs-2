From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Fri, 23 Apr 2021 06:16:56 +0000
Message-ID: <120009.rc618963746@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc617714254@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc617714254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618963746
X-GitHub-Login: dotlambda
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

Can you link that issue in the comment?

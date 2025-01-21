From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Tue, 21 Jan 2025 12:40:40 +0000
Message-ID: <259584.rc1923658963@nixpkgs.nixlore.dev>
In-Reply-To: <259584.patch.0678e168f451@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev> <259584.patch.0678e168f451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#discussion_r1923658963
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow-wifi/package.nix b/pkgs/by-name/sp/sparrow-wifi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +    gpsd
> +    wirelesstools
> +    bluez
> +    aircrack-ng
> +    john
> +    iw
> +    ubertooth
> +    qt5.qtwayland

qtwayland would go in buildInputs, unless I am missing something.
Otherwise the result will depend on all development libraries.

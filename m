From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Tue, 29 Mar 2022 13:02:48 +0000
Message-ID: <160246.rc837447925@nixpkgs.nixlore.dev>
In-Reply-To: <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r837447925
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      url = "https://videomap.it/script/dms-ubuntu-x32";
> +      sha256 = "1d62d7jz50wzk5rqqm3xab66jdzi9i1j6mwxf7r7nsgm6j5zz8r4";
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://videomap.it/script/dms-ubuntu-arm64";
> +      sha256 = "1l1x7iqbxn6zsh3d37yb5x15qsxlwy3cz8g2g8vnzkgaafw9vva0";
> +    };
> +

Can you remove this blank space? My TOC.

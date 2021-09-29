From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Wed, 29 Sep 2021 09:14:44 +0000
Message-ID: <135789.rc718315123@nixpkgs.nixlore.dev>
In-Reply-To: <135789.patch.cc0ac2c9d438@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev> <135789.patch.cc0ac2c9d438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r718315123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/8.nix b/pkgs/applications/networking/cisco-packet-tracer/8.nix
> @@ -0,0 +1,128 @@
> [...]
> +        --prefix LD_LIBRARY_PATH : "$out/opt/pt/bin"
> +
> +      # Keep source archive cached, to avoid re-downloading
> +      ln -s $src $out/usr/share/
> +    '';
> +  };
> +
> +  desktopItem = makeDesktopItem {

Please use copyDesktopItems.

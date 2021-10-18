From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Mon, 18 Oct 2021 11:55:07 +0000
Message-ID: <135789.rc730844800@nixpkgs.nixlore.dev>
In-Reply-To: <135789.rc718315123@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev> <135789.rc718315123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r730844800
X-GitHub-Login: lucasew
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

Done

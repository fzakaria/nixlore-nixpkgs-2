From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacnet-stack: init at 1.0.0
Date: Fri, 04 Sep 2020 20:11:34 +0000
Message-ID: <96872.rc483825600@nixpkgs.nixlore.dev>
In-Reply-To: <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
References: <96872@nixpkgs.nixlore.dev> <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96872#discussion_r483825600
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bacnet-stack/default.nix b/pkgs/tools/networking/bacnet-stack/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    cp bin/* $out/bin/.
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "BACnet open source protocol stack for embedded systems, Linux, and Windows";
> +    platforms = platforms.linux;
> +    license = licenses.gpl2;
> +  };

All packages need a maintainer

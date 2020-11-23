From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide libwpe for webkitgtk in Wayland
Date: Mon, 23 Nov 2020 23:44:23 +0000
Message-ID: <103728.rc529068756@nixpkgs.nixlore.dev>
In-Reply-To: <103728.patch.73a958cfccca@nixpkgs.nixlore.dev>
References: <103728@nixpkgs.nixlore.dev> <103728.patch.73a958cfccca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103728#discussion_r529068756
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwpe/fdo.nix b/pkgs/development/libraries/libwpe/fdo.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  depsBuildBuild = [
> +    pkg-config
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkgconfig

eval error

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] cinnamon: package and add default xapps, upgrade to latest
Date: Wed, 24 Nov 2021 15:40:56 +0000
Message-ID: <147080.rc756199784@nixpkgs.nixlore.dev>
In-Reply-To: <147080.patch.db93a29ef36e@nixpkgs.nixlore.dev>
References: <147080@nixpkgs.nixlore.dev> <147080.patch.db93a29ef36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147080#discussion_r756199784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xreader/default.nix b/pkgs/desktops/cinnamon/xreader/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    libxml2
> +    libsecret
> +    poppler
> +    libspectre
> +    libgxps
> +    webkitgtk
> +    nodePackages.mathjax
> +    ninja

Likely should go to `nativeBuildInputs`.

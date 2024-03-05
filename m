From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-shana: init at 0.3.9
Date: Tue, 05 Mar 2024 16:04:20 +0000
Message-ID: <253387.rc1513091741@nixpkgs.nixlore.dev>
In-Reply-To: <253387@nixpkgs.nixlore.dev>
References: <253387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253387#discussion_r1513091741
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-shana/default.nix b/pkgs/development/libraries/xdg-desktop-portal-shana/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ninja
> +  ];
> +
> +  buildInputs = [
> +    xdg-desktop-portal
> +  ];
> +
> +  configurePhase = "";# needed for letting meson run

I'm intrigued :laughing: So this prevents `./configure` from running at all? But which part of the derivation starts `meson` then?

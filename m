From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayout: init at 1.1.3
Date: Sat, 13 Aug 2022 17:03:53 +0000
Message-ID: <185113.rc945169488@nixpkgs.nixlore.dev>
In-Reply-To: <185113.patch.1f8cd230a796@nixpkgs.nixlore.dev>
References: <185113@nixpkgs.nixlore.dev> <185113.patch.1f8cd230a796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185113#discussion_r945169488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wayout/default.nix b/pkgs/tools/wayland/wayout/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    description = "Simple output management tool for wlroots based compositors implementing";
> +    homepage = "https://git.sr.ht/~shinyzenith/wayout";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ onny ];
> +    broken = stdenv.isDarwin; # Build failed on Darwin
> +  };
> +
> +}

NIT here shouldn't be a new line

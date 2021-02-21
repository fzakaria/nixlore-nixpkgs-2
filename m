From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: 1.0.30 -> 1.0.32
Date: Sun, 21 Feb 2021 13:23:12 +0000
Message-ID: <113707.rc579806843@nixpkgs.nixlore.dev>
In-Reply-To: <113707.rc579386041@nixpkgs.nixlore.dev>
References: <113707@nixpkgs.nixlore.dev> <113707.rc579386041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113707#discussion_r579806843
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -1,10 +1,102 @@
> [...]
> +    libxml2
> +    poppler
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  configureFlags =
> +    lib.optional (avahi != null)   "--with-avahi"

what do you mean by undefined behavior ?

From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Thu, 30 Jun 2022 21:07:48 +0000
Message-ID: <179752.rc911446044@nixpkgs.nixlore.dev>
In-Reply-To: <179752.patch.abf66be4b208@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.patch.abf66be4b208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r911446044
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
> @@ -0,0 +1,91 @@
> [...]
> +  # optional
> +  # analitza,
> +  # julia_17-bin,
> +  # libqalculate,
> +  # luajit,
> +  # python3,
> +  # R,
> +  # sage,

I was unsure if there was a better way to provide the backends since I think it links them in the output hence causing total output to grow

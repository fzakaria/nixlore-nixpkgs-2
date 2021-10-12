From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Tue, 12 Oct 2021 12:59:20 +0000
Message-ID: <140889.rc727112389@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.cecbb55fb0e8@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.cecbb55fb0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r727112389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/python-modules/sage-setup.nix b/pkgs/applications/science/math/sage/python-modules/sage-setup.nix
> @@ -0,0 +1,20 @@
> [...]
> +    pkgconfig
> +  ];
> +
> +  preBuild = ''
> +    cd pkgs/sage-setup
> +  '';
> +
> +  doCheck = false; # sagelib depends on sage-setup, but sage-setup's tests depend on sagelib

Missing meta.

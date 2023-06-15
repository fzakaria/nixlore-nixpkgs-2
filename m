From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Thu, 15 Jun 2023 11:06:54 +0000
Message-ID: <218239.rc1230843653@nixpkgs.nixlore.dev>
In-Reply-To: <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1230843653
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    gfortran
> +    libGL
> +    libGLU
> +    tcl
> +    tk.dev
> +    togl
> +    libXmu
> +  ];

Same here, shouldn't some of them belong to `nativeBuildInputs` ?

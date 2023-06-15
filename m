From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Thu, 15 Jun 2023 07:59:12 +0000
Message-ID: <218239.rc1230602462@nixpkgs.nixlore.dev>
In-Reply-To: <218239.rc1118020745@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.rc1118020745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1230602462
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    tcl
> +    tk.dev
> +    togl
> +    xorg.libXmu
> +  ];
> +
> +  configurePhase = ''
> +    cp ${bwidget.src} external/src/${bwidget.tgz}

How about adding `bwidget` in `development/libraries/` as a derivation then ?

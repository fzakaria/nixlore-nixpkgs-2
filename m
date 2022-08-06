From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sat, 06 Aug 2022 17:54:23 +0000
Message-ID: <185427.rc939556254@nixpkgs.nixlore.dev>
In-Reply-To: <185427.rc939552807@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.rc939552807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939556254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    webkitgtk
> +  ];
> +
> +  unpackPhase = "true";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share
> +    dpkg -x $src $out/tmp

Also why is this first copied into tmp and later moved? We can copy this straight into place and change everything we want or delete unwanted files before copying

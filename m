From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] guacamole: init at 1.4.0
Date: Tue, 08 Nov 2022 20:13:25 +0000
Message-ID: <184255.rc1017071741@nixpkgs.nixlore.dev>
In-Reply-To: <184255.patch.660f42ddfba1@nixpkgs.nixlore.dev>
References: <184255@nixpkgs.nixlore.dev> <184255.patch.660f42ddfba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184255#discussion_r1017071741
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/guacamole/default.nix b/pkgs/servers/guacamole/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    freerdp
> +    autoreconfHook
> +    pkg-config
> +    cairo
> +    libpng
> +    libjpeg_turbo
> +    libossp_uuid
> +    freerdp

this appears twice. this line should be removed

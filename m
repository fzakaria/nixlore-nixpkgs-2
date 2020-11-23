From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init cog at 0.6.0
Date: Mon, 23 Nov 2020 23:37:30 +0000
Message-ID: <96140.rc529066167@nixpkgs.nixlore.dev>
In-Reply-To: <96140.patch.b2eb8992c78f@nixpkgs.nixlore.dev>
References: <96140@nixpkgs.nixlore.dev> <96140.patch.b2eb8992c78f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96140#discussion_r529066167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwpe/fdo.nix b/pkgs/development/libraries/libwpe/fdo.nix
> @@ -0,0 +1,51 @@
> [...]
> +    glib
> +    libwpe
> +    libxkbcommon
> +    libGL
> +    libX11
> +  ];
> +
> +  nativeBuildInputs = [

Please list native first.

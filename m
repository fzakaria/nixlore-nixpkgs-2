From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Thu, 13 Apr 2023 12:20:29 +0000
Message-ID: <217060.rc1165441977@nixpkgs.nixlore.dev>
In-Reply-To: <217060.patch.33f834312c27@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev> <217060.patch.33f834312c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#discussion_r1165441977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    html-tidy
> +    pybind11
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/gabmus/syndication-domination";
> +    description = "An RSS/Atom parser";
> +    license = licenses.gpl3Plus;

Missing maintainer

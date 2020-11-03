From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 03 Nov 2020 09:41:19 +0000
Message-ID: <101796.rc516534101@nixpkgs.nixlore.dev>
In-Reply-To: <101796.rc516248733@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.rc516248733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r516534101
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/tilp2/default.nix b/pkgs/applications/science/math/tilp2/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    autoreconfHook
> +    pkgconfig
> +    intltool
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    gnome2.gtk

It has an UI, and it does work, so I guess it doesn't need wrapGAppsHook

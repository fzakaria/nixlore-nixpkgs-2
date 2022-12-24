From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Sat, 24 Dec 2022 22:46:16 +0000
Message-ID: <207534.rc1056879515@nixpkgs.nixlore.dev>
In-Reply-To: <207534.rc1056827207@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.rc1056827207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1056879515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    mesa
> +    nettle
> +    pcre
> +    pcre2
> +    python39Packages.pillow
> +    udev
> +    wayland
> +    xorg.libX11

It is actually better doing it like this because inheriting from top-level breaks splicing.

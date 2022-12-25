From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Sun, 25 Dec 2022 21:39:28 +0000
Message-ID: <207534.rc1057000582@nixpkgs.nixlore.dev>
In-Reply-To: <207534.rc1056827207@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.rc1056827207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1057000582
X-GitHub-Login: AndersonTorres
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

Well, why not using `pkgs` then? As far as I remember, splicing is problematic only in very special cases, and it is fixed by explicit decoration like `splicedPackages`, not by a magic choice of "should I use xorg.libxcb or libxcb?".

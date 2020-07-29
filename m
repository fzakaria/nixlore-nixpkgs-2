From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbattbar: init at 1.4.9
Date: Wed, 29 Jul 2020 08:04:24 +0000
Message-ID: <94102.rc462114356@nixpkgs.nixlore.dev>
In-Reply-To: <94102.patch.4733735ebf6e@nixpkgs.nixlore.dev>
References: <94102@nixpkgs.nixlore.dev> <94102.patch.4733735ebf6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94102#discussion_r462114356
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xbattbar/default.nix b/pkgs/applications/misc/xbattbar/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -m 0755 xbattbar-check-acpi $out/libexec/
> +    install -m 0755 xbattbar-check-sys $out/libexec/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Display battery status in X11";
> +    homepage = "https://salsa.debian.org/debian/xbattbar";
> +    license = licenses.gpl2;

`licenses.gpl2` is deprecated, consider using `licenses.gpl2Plus` or `licenses.gpl2Only`.

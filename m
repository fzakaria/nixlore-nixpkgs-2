From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammactl: init at unstable-2021-09-13
Date: Wed, 09 Mar 2022 00:18:37 +0000
Message-ID: <163388.rc822185065@nixpkgs.nixlore.dev>
In-Reply-To: <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
References: <163388@nixpkgs.nixlore.dev> <163388.patch.1b095174cc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163388#discussion_r822185065
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-gammactl/default.nix b/pkgs/tools/wayland/wl-gammactl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    description = "Contrast, brightness, and gamma adjustments for Wayland";
> +    longDescription = ''
> +      Small GTK GUI application to set contrast, brightness, and gamma for wayland compositors which
> +      support the wlr-gamma-control protocol extension.
> +    '';
> +    homepage = "https://github.com/mischw/wl-gammactl";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

I imagine this only works on Linux, given it's aimed at wayland?

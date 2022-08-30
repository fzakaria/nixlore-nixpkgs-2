From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpaw: init at 22.8.0
Date: Tue, 30 Aug 2022 20:22:39 +0000
Message-ID: <188948.rc958896130@nixpkgs.nixlore.dev>
In-Reply-To: <188948@nixpkgs.nixlore.dev>
References: <188948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188948#discussion_r958896130
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvdwxc/default.nix b/pkgs/development/libraries/libvdwxc/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  hardeningDisable = [
> +    "format"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Portable C library of density functionals with van der Waals interactions for density functional theory";

`pkgs/development/libraries` these days has a `science` subdir that this probably belongs in.

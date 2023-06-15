From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Thu, 15 Jun 2023 11:06:07 +0000
Message-ID: <218239.rc1230842942@nixpkgs.nixlore.dev>
In-Reply-To: <218239.patch.4cc722ec6e74@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.patch.4cc722ec6e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1230842942
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/togl/default.nix b/pkgs/development/libraries/togl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [
> +    tcl
> +    tk.dev
> +    libGL
> +    libX11
> +    libXmu
> +  ];

Are all these things needs to be in `buildInputs` ? Shouldn't they belong to `nativeBuildInputs` ?

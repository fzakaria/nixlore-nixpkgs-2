From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asl: init at 142-bld211
Date: Wed, 03 Nov 2021 16:17:04 +0000
Message-ID: <144167.rc742110403@nixpkgs.nixlore.dev>
In-Reply-To: <144167.patch.2b6ba95a192d@nixpkgs.nixlore.dev>
References: <144167@nixpkgs.nixlore.dev> <144167.patch.2b6ba95a192d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144167#discussion_r742110403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/asl/default.nix b/pkgs/development/compilers/asl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    incdir="${placeholder "out"}/include/asl" \
> +    libdir="${placeholder "out"}/lib/asl" \
> +    mandir="${placeholder "out"}/share/man" \
> +    substituteAll ${./Makefile-nixos.def} Makefile.def
> +    mkdir -p .objdir
> +  '';
> +
> +  hardenedDisable = [ "all" ];

Is this really required?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assemblers for 8-bit chips
Date: Sat, 11 Sep 2021 16:00:31 +0000
Message-ID: <137142.rc706629526@nixpkgs.nixlore.dev>
In-Reply-To: <137142.patch.8d06eef65520@nixpkgs.nixlore.dev>
References: <137142@nixpkgs.nixlore.dev> <137142.patch.8d06eef65520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137142#discussion_r706629526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/atasm/default.nix b/pkgs/development/compilers/atasm/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      ZLIB="-L${zlib}/lib -lz"
> +      UNIX="-DUNIX"
> +    )
> +  '';
> +
> +  preInstall = ''
> +    install -d $out/share/doc/${pname} $out/man/man1
> +    installFlagsArray+=(

installFlags

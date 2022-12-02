From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Fri, 02 Dec 2022 02:01:16 +0000
Message-ID: <93436.rc1037721484@nixpkgs.nixlore.dev>
In-Reply-To: <93436.patch.526557d31b97@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev> <93436.patch.526557d31b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#discussion_r1037721484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    # Add vivado and xsdk to bin folder
> +    mkdir $out/bin
> +    ln -s $out/opt/Vivado/2017.2/bin/vivado $out/bin/vivado
> +    ln -s $out/opt/SDK/2017.2/bin/xsdk $out/bin/xsdk
> +  '';
> +
> +  postFixup = ''
> +    # Hack around lack of libtinfo in NixOS

libtinfo that is contained in ncurses6

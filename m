From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Netclient: init at 0.20.3
Date: Sun, 16 Jul 2023 13:21:53 +0000
Message-ID: <243726.rc1264683781@nixpkgs.nixlore.dev>
In-Reply-To: <243726.rc1264674097@nixpkgs.nixlore.dev>
References: <243726@nixpkgs.nixlore.dev> <243726.rc1264674097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243726#discussion_r1264683781
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netclient/default.nix b/pkgs/applications/networking/netclient/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    xorg.libXcursor
> +    xorg.libXi
> +    xorg.libXinerama
> +    xorg.libXrandr
> +  ];
> +
> +  postInstall = ''
> +    install -Dm444 build/netclient.service -t $out/lib/systemd/netclient.service

Can be ignored, or remove postInstall (as not really needed)

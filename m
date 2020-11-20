From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ctrlr: init at 5.3.201
Date: Fri, 20 Nov 2020 23:09:20 +0000
Message-ID: <104396.rc528017626@nixpkgs.nixlore.dev>
In-Reply-To: <104396.patch.2d47131a3fec@nixpkgs.nixlore.dev>
References: <104396@nixpkgs.nixlore.dev> <104396.patch.2d47131a3fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104396#discussion_r528017626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    ./patch-LAudio.cpp
> +  ];
> +
> +  buildInputs = [
> +    libGL libX11 libbfd zlib udev alsaLib freetype libXrandr libXinerama libXext
> +    libXcomposite libXcursor libiberty
> +  ];
> +  nativeBuildInputs = [ unzip ];

Just a nitpick: this is normally before buildInputs.

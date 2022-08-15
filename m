From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: init at 3.0.7
Date: Mon, 15 Aug 2022 20:17:03 +0000
Message-ID: <185749.rc946091008@nixpkgs.nixlore.dev>
In-Reply-To: <185749.patch.7768df2d2ad7@nixpkgs.nixlore.dev>
References: <185749@nixpkgs.nixlore.dev> <185749.patch.7768df2d2ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185749#discussion_r946091008
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +    xorg.libXrandr
> +    xorg.libXrender
> +    xorg.libXScrnSaver
> +    xorg.libxshmfence
> +    xorg.libXtst
> +  ];
> +
> +  unpackPhase = "dpkg-deb -x $src .";

Would postUnpack and PostInstall work here?

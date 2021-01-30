From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xviewer: init at 2.8.3
Date: Sat, 30 Jan 2021 20:33:34 +0000
Message-ID: <111292.rc567311206@nixpkgs.nixlore.dev>
In-Reply-To: <111292.patch.27ee15218bb4@nixpkgs.nixlore.dev>
References: <111292@nixpkgs.nixlore.dev> <111292.patch.27ee15218bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111292#discussion_r567311206
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xviewer/default.nix b/pkgs/desktops/cinnamon/xviewer/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  postAutoreconf = ''
> +    substituteInPlace configure --replace /usr/bin/file "${file}/bin/file"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A generic Image viewer from Linux Mint";

s/Image/image/

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Sun, 02 Jul 2023 10:54:37 +0000
Message-ID: <215316.rc1249432729@nixpkgs.nixlore.dev>
In-Reply-To: <215316.patch.ac70c89315d5@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev> <215316.patch.ac70c89315d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#discussion_r1249432729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/3.x.nix b/pkgs/applications/networking/p2p/transmission/3.x.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "-DINSTALL_LIB=ON"
> +  ];
> +
> +  meta = {
> +    description = "Old version of libtransmission library for apps that depend on it";
> +    homepage = "http://www.transmissionbt.com/";
> +    license = lib.licenses.gpl2Plus; # parts are under MIT
> +    maintainers = with lib.maintainers; [ ];

Who wants to?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Wed, 02 Nov 2022 22:07:16 +0000
Message-ID: <199231.rc1012337769@nixpkgs.nixlore.dev>
In-Reply-To: <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev> <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#discussion_r1012337769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/go2tv/default.nix b/pkgs/applications/video/go2tv/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "-s" "-w"
> +    "-linkmode=external"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Cast media files to UPnP/DLNA Media Renderers and Smart TVs";
> +    homepage = "https://github.com/alexballas/go2tv";
> +    license = licenses.mit;

Missing meta.maintainers

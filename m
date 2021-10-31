From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: 1.3.3 -> 1.4.2
Date: Sun, 31 Oct 2021 08:11:51 +0000
Message-ID: <143654.rc739774102@nixpkgs.nixlore.dev>
In-Reply-To: <143654.rc739235537@nixpkgs.nixlore.dev>
References: <143654@nixpkgs.nixlore.dev> <143654.rc739235537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143654#discussion_r739774102
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -95,51 +129,88 @@ _EOF
> [...]
> -    pkg-config autoconf automake libtool m4 python3
> -  ] ++ lib.optionals useGtk [ intltool wrapGAppsHook ];
> +    autoconf
> +    automake
> +    libtool
> +    m4
> +    pkg-config
> +    python3

We cannot - handbrake uses a strange custom builder.

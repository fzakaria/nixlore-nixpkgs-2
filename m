From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyleds: init at unstable-2021-04-08
Date: Fri, 24 Mar 2023 13:27:52 +0000
Message-ID: <222744.rc1147579303@nixpkgs.nixlore.dev>
In-Reply-To: <222744.patch.d7887373fe07@nixpkgs.nixlore.dev>
References: <222744@nixpkgs.nixlore.dev> <222744.patch.d7887373fe07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222744#discussion_r1147579303
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keyleds/default.nix b/pkgs/applications/misc/keyleds/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pkg-config
> +    libuv
> +    libX11
> +    libXi
> +    libyaml
> +    luajit
> +    udev
> +  ];

Looks like something should stay in `buildInputs`. Would you please try setting `strictDeps = true`?

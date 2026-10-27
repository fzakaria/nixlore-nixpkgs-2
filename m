From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.8.0
Date: Tue, 27 Oct 2026 15:07:51 +0000
Message-ID: <575637.rc4390380144@nixpkgs.nixlore.dev>
In-Reply-To: <575637.rc4388768826@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.rc4388768826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4390380144
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027150751.zYiKdnB7v_s8hVCuKehjiLoYcwMoKsf5rEfpdMwnv4A@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    wayland-scanner
> +  ];
> +
> +  buildInputs = [
> +    wayland
> +    wayland-protocols
> +    libxkbcommon
> +  ];

rill doesn't handle any command line args; see

https://codeberg.org/lzj15/rill/src/commit/7b3ce20659218c86cf25ff66a2e600af03b33cf7/src/main.zig#L15

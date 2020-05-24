From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 13:04:39 +0000
Message-ID: <88767.rc429634623@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429626167@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429626167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429634623
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    libcroco
> +    libxml2
> +    libxkbcommon
> +  ];
> +
> +  cargoSha256 = "1fkhj4i2l2hdk9wvld6ryvnm1mxfwx3s555r7n42pg9f5namn1sr";
> +
> +  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";

This is likely an upstream bug and should be fixed there: https://github.com/NixOS/nixpkgs/issues/36468

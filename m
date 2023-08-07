From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapper: init at 2.6.2
Date: Mon, 07 Aug 2023 14:34:50 +0000
Message-ID: <247733.rc1285959841@nixpkgs.nixlore.dev>
In-Reply-To: <247733.patch.9d5724088a87@nixpkgs.nixlore.dev>
References: <247733@nixpkgs.nixlore.dev> <247733.patch.9d5724088a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247733#discussion_r1285959841
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    wayland
> +    libX11
> +    udev
> +    libusb1
> +  ];
> +
> +  meta = {
> +    description = "A cross-platform context-aware key remapper";

I would keep those attributes sorted alphabetically.

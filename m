From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge-beta: init at 91.0.864.27
Date: Sat, 22 May 2021 16:05:51 +0000
Message-ID: <123805.rc637420832@nixpkgs.nixlore.dev>
In-Reply-To: <123805.rc637419104@nixpkgs.nixlore.dev>
References: <123805@nixpkgs.nixlore.dev> <123805.rc637419104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123805#discussion_r637420832
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +    flac harfbuzz icu libpng opusWithCustomModes snappy speechd
> +    bzip2 libcap at-spi2-atk at-spi2-core
> +    libkrb5 libdrm mesa coreutils
> +    libxkbcommon wayland
> +  ] ++ optional pulseSupport libpulseaudio
> +    ++ optional libvaSupport libva
> +    ++ optional vulkanSupport vulkan-loader
> +    ++ [ gtk3 ];

Should this change also be applied to Chrome?

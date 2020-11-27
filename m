From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Fri, 27 Nov 2020 13:33:45 +0000
Message-ID: <104658.rc531604875@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc528657187@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc528657187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r531604875
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    wayland
> +    wayland-protocols
> +    cldr-emoji-annotation
> +    json_c
> +    libGL
> +    libevent
> +    libuuid
> +    libselinux

They are not being propagated by systemd, same as other dependencies such as fribidi and libthai. So I have to manually add them.

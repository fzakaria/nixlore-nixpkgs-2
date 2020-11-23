From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 12:08:25 +0000
Message-ID: <104658.rc528657187@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.85a30b1fd8b8@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.85a30b1fd8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r528657187
X-GitHub-Login: CoelacanthusHex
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

Is it necessary?
I didn't see it in .spec of Fedora

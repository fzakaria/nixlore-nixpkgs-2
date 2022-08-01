From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Mon, 01 Aug 2022 00:54:43 +0000
Message-ID: <181788.rc934068135@nixpkgs.nixlore.dev>
In-Reply-To: <181788.rc933763272@nixpkgs.nixlore.dev>
References: <181788@nixpkgs.nixlore.dev> <181788.rc933763272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181788#discussion_r934068135
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    pixman
> +    pipewire
> +    libcap
> +    stb
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake

Hmm I don't think `cmake` is required actually, must have just have been left over from the original I copied. I made a pass to remove unused `buildInputs` but I neglected the `nativeBuildInputs`.  But yes both meson and ninja are legitimately needed.

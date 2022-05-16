From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprland: init at 0.6.0beta
Date: Mon, 16 May 2022 21:34:08 +0000
Message-ID: <169960.rc874177086@nixpkgs.nixlore.dev>
In-Reply-To: <169960.patch.4979af055282@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev> <169960.patch.4979af055282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960#discussion_r874177086
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprland/default.nix b/pkgs/applications/window-managers/hyprland/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    sha256 = "sha256-wP0I8Y2cC6XadL5+XEXJnIKlPDo6u7gJys0TykqBe4A=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +
> +    wayland

One can also use `wayland-scanner` here and `wayland` in `buildInputs` to make it more clear. I'd also drop the empty line above. But I'd say both changes are optional as it works either way (although the first change has advantages).

From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] melody: init at 2.2.1
Date: Mon, 14 Sep 2020 20:49:53 +0000
Message-ID: <97995.rc488211552@nixpkgs.nixlore.dev>
In-Reply-To: <97995.patch.4392f533e673@nixpkgs.nixlore.dev>
References: <97995@nixpkgs.nixlore.dev> <97995.patch.4392f533e673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97995#discussion_r488211552
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/melody/default.nix b/pkgs/applications/audio/melody/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  nativeBuildInputs = [
> +    desktop-file-utils
> +    meson
> +    ninja
> +    pkgconfig
> +    python3
> +    vala
> +    wrapGAppsHook

Sort alphabetically

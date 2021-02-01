From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybox: init at unstable-2020-05-01
Date: Mon, 01 Feb 2021 23:48:20 +0000
Message-ID: <111615.rc568221819@nixpkgs.nixlore.dev>
In-Reply-To: <111615.patch.f5e4a32d4b2d@nixpkgs.nixlore.dev>
References: <111615@nixpkgs.nixlore.dev> <111615.patch.f5e4a32d4b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111615#discussion_r568221819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/waybox/default.nix b/pkgs/applications/window-managers/waybox/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [ pkg-config meson ninja ];
> +  buildInputs = [
> +    libxkbcommon
> +    wayland
> +    wayland-protocols
> +    wlroots
> +    pixman
> +    libudev

```suggestion
    udev
```

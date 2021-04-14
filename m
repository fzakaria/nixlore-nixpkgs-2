From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: init at unstable-2021-04-08
Date: Wed, 14 Apr 2021 07:06:52 +0000
Message-ID: <119387.rc612990228@nixpkgs.nixlore.dev>
In-Reply-To: <119387.patch.3943b3ddf21b@nixpkgs.nixlore.dev>
References: <119387@nixpkgs.nixlore.dev> <119387.patch.3943b3ddf21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119387#discussion_r612990228
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "river";
> +    rev = "9e3e92050e04320949c6cd995273c30319ebd515";
> +    sha256 = "1v8dpbadsb3c7bc84sai09dbqv5s5s5d77vs12kdkd45x0ppmk3j";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ wayland xwayland wayland-protocols wlroots pixman
> +    libxkbcommon pixman libudev libevdev libX11 libGL

```suggestion
    libxkbcommon pixman udev libevdev libX11 libGL
```

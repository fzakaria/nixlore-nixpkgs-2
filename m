From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Mon, 05 Oct 2020 02:51:38 +0000
Message-ID: <99604.rc499324701@nixpkgs.nixlore.dev>
In-Reply-To: <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r499324701
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    sha256 = "+Ww1rsUR7qe/BixLPR8GiRc3C6QmpLzWpT2wym8b4/M=";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config wayland scdoc makeWrapper ];
> +
> +  buildInputs = [
> +    wlroots wayland wayland-protocols pixman libxkbcommon cairo
> +    pango.dev fontconfig pandoc udev

```suggestion
    pango.dev fontconfig pandoc systemd
```

that is an alias IIRC

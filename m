From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Tue, 06 Oct 2020 02:19:13 +0000
Message-ID: <99604.rc499969423@nixpkgs.nixlore.dev>
In-Reply-To: <99604.rc499322771@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.rc499322771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r499969423
X-GitHub-Login: berbiche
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

Fixed. `pango` alone works.

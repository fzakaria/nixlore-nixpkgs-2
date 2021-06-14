From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Mon, 14 Jun 2021 14:35:12 +0000
Message-ID: <125308.rc651005025@nixpkgs.nixlore.dev>
In-Reply-To: <125308.rc650920030@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev> <125308.rc650920030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#discussion_r651005025
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ meson pkg-config ninja ];
> +  buildInputs = [ wayland obs-studio libX11 ];
> +
> +  meta = with lib; {
> +    description = "An obs-studio plugin that allows you to screen capture on wlroots based wayland compositors";
> +    homepage = "https://hg.sr.ht/~scoopta/wlrobs";
> +    maintainers = with maintainers; [ grahamc V ];
> +    license = licenses.gpl3;

[GPL-3.0+](https://hg.sr.ht/~scoopta/wlrobs/browse/src/main.c?rev=4184a4a8ea7dc054c993efa16007f3a75b2c6f51#L7)

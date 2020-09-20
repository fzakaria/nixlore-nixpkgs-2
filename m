From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-network-displays: init at 0.90.4
Date: Sun, 20 Sep 2020 18:02:01 +0000
Message-ID: <96951.rc491716791@nixpkgs.nixlore.dev>
In-Reply-To: <96951.patch.4d4516a04e6f@nixpkgs.nixlore.dev>
References: <96951@nixpkgs.nixlore.dev> <96951.patch.4d4516a04e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96951#discussion_r491716791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gnome-network-displays/default.nix b/pkgs/applications/networking/gnome-network-displays/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Undeclared dependency on gio-unix-2.0, see:
> +    # https://github.com/NixOS/nixpkgs/issues/36468 and
> +    # https://gitlab.gnome.org/GNOME/gnome-network-displays/-/merge_requests/147
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/gnome-network-displays/-/merge_requests/147.patch";

This MR has not been merged yet so the hash will change when someone pushes into it.

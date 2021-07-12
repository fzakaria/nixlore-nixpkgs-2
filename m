From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rhythmbox daap support
Date: Mon, 12 Jul 2021 11:05:47 +0000
Message-ID: <129819.rc667835160@nixpkgs.nixlore.dev>
In-Reply-To: <129819.patch.797338de5067@nixpkgs.nixlore.dev>
References: <129819@nixpkgs.nixlore.dev> <129819.patch.797338de5067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129819#discussion_r667835160
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhythmbox/default.nix b/pkgs/applications/audio/rhythmbox/default.nix
> @@ -18,6 +19,25 @@
> [...]
> +  # The API version of libdmapsharing required by rhythmbox 3.4.4 is 3.0.
> +
> +  # This PR would solve the issue:
> +  # https://gitlab.gnome.org/GNOME/rhythmbox/-/merge_requests/12
> +  # Unfortunately applying this patch produces a rhythmbox which
> +  # cannot fetch data from DAAP shares.
> +
> +  libdmapsharing_3 = libdmapsharing.overrideAttrs (old : rec {

There should not be a space before colon.

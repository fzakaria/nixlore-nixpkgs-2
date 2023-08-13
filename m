From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst123: init at 0.4.1
Date: Sun, 13 Aug 2023 12:55:32 +0000
Message-ID: <248105.rc1292783500@nixpkgs.nixlore.dev>
In-Reply-To: <248105.rc1292685985@nixpkgs.nixlore.dev>
References: <248105@nixpkgs.nixlore.dev> <248105.rc1292685985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248105#discussion_r1292783500
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gst123/default.nix b/pkgs/applications/audio/gst123/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, pkg-config
> +, wrapGAppsHook
> +, gst_all_1
> +, gtk3
> +, ncurses
> +}:
> +
> +stdenv.mkDerivation rec {

I believe we should not overload newcomers with this `finalAttrs` pattern yet. We can just modernize the expression later.

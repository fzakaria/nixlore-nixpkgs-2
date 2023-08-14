From: "swesterfeld" <swesterfeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst123: init at 0.4.1
Date: Mon, 14 Aug 2023 12:54:12 +0000
Message-ID: <248105.rc1293421884@nixpkgs.nixlore.dev>
In-Reply-To: <248105.rc1292685985@nixpkgs.nixlore.dev>
References: <248105@nixpkgs.nixlore.dev> <248105.rc1292685985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248105#discussion_r1293421884
X-GitHub-Login: swesterfeld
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

Well, I am not really the right person to give a useful opinion on whether using `rec` or `finalAttrs` is better for new packages, but I changed it now.

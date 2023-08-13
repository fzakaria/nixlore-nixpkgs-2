From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst123: init at 0.4.1
Date: Sun, 13 Aug 2023 17:11:48 +0000
Message-ID: <248105.rc1292827659@nixpkgs.nixlore.dev>
In-Reply-To: <248105.rc1292685985@nixpkgs.nixlore.dev>
References: <248105@nixpkgs.nixlore.dev> <248105.rc1292685985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248105#discussion_r1292827659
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

OK then.
Now, instead of saying "use finalAttrs, it is nice and cute", show the places where the code should be modified.

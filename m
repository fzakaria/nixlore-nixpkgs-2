From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: fix cross compilation
Date: Wed, 07 Sep 2022 20:39:49 +0000
Message-ID: <190173.rc965273892@nixpkgs.nixlore.dev>
In-Reply-To: <190173.patch.63be0d9b2c79@nixpkgs.nixlore.dev>
References: <190173@nixpkgs.nixlore.dev> <190173.patch.63be0d9b2c79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190173#discussion_r965273892
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -24,6 +24,7 @@
>  , waylandSupport ? stdenv.isLinux
>    , wayland
>    , wayland-protocols
> +  , wayland-scanner

How exactly it fixes cross compilation?

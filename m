From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: fix cross compilation
Date: Fri, 16 Sep 2022 12:56:50 +0000
Message-ID: <190173.rc972995672@nixpkgs.nixlore.dev>
In-Reply-To: <190173.rc965273892@nixpkgs.nixlore.dev>
References: <190173@nixpkgs.nixlore.dev> <190173.rc965273892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190173#discussion_r972995672
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -24,6 +24,7 @@
>  , waylandSupport ? stdenv.isLinux
>    , wayland
>    , wayland-protocols
> +  , wayland-scanner

I had fixed this in #187797, which is still in staging. Not sure what will happen now.

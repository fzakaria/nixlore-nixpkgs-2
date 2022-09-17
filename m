From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smart-wallpaper: unstable-2022-09-01 -> unstable-2022-09-15
Date: Sat, 17 Sep 2022 14:31:34 +0000
Message-ID: <191381.rc973592271@nixpkgs.nixlore.dev>
In-Reply-To: <191381.patch.bc57bb863039@nixpkgs.nixlore.dev>
References: <191381@nixpkgs.nixlore.dev> <191381.patch.bc57bb863039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191381#discussion_r973592271
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/smart-wallpaper/default.nix b/pkgs/tools/X11/smart-wallpaper/default.nix
> @@ -5,17 +5,18 @@
>  , xdpyinfo
>  , killall
>  , xwinwrap
> +, swaybg

Shall we add this to the wrapper as well?

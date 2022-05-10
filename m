From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtkd: 3.9.0 -> 3.10.0 and add possibility to use different D compilers
Date: Tue, 10 May 2022 15:38:16 +0000
Message-ID: <143912.rc869398366@nixpkgs.nixlore.dev>
In-Reply-To: <143912.rc867996150@nixpkgs.nixlore.dev>
References: <143912@nixpkgs.nixlore.dev> <143912.rc867996150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143912#discussion_r869398366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
> @@ -1,39 +1,24 @@
> [...]
>  
>  let
>    inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad;
>  in stdenv.mkDerivation rec {
>    pname = "gtkd";
> -  version = "3.9.0";
> -
> -  outputs = [ "out" "dev" ];

hmmm, I don't know how to properly debug this.

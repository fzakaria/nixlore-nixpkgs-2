From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME 40 fixups
Date: Wed, 24 Mar 2021 23:35:04 +0000
Message-ID: <117535.rc600942586@nixpkgs.nixlore.dev>
In-Reply-To: <117535.patch.8c9e14f05444@nixpkgs.nixlore.dev>
References: <117535@nixpkgs.nixlore.dev> <117535.patch.8c9e14f05444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117535#discussion_r600942586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-calendar/default.nix b/pkgs/desktops/gnome-3/apps/gnome-calendar/default.nix
> @@ -34,10 +34,8 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      # https://gitlab.gnome.org/GNOME/gnome-calendar/-/merge_requests/84
> -    (fetchpatch {

Please remove fetchpatch from inputs.

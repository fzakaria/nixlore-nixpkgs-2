From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:47:32 +0000
Message-ID: <209325.rc1069398199@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069398199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome-xorg.nix b/nixos/tests/gnome-xorg.nix
> @@ -1,8 +1,6 @@
>  import ./make-test-python.nix ({ pkgs, lib, ...} : {
>    name = "gnome-xorg";
> -  meta = with lib; {
> -    maintainers = teams.gnome.members;
> -  };
> +  meta.maintainers = lib.teams.gnome.members;

That's a good change 👍🏼

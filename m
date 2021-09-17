From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alliance: 5.1.1 -> unstable-2020-12-04
Date: Fri, 17 Sep 2021 12:49:36 +0000
Message-ID: <136637.rc711027377@nixpkgs.nixlore.dev>
In-Reply-To: <136637.rc711019236@nixpkgs.nixlore.dev>
References: <136637@nixpkgs.nixlore.dev> <136637.rc711019236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136637#discussion_r711027377
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/alliance/default.nix b/pkgs/applications/science/electronics/alliance/default.nix
> @@ -1,74 +1,46 @@
> [...]
> -  '';
> -
> -  postInstall = ''
> -    sed -i "s|ALLIANCE_TOP|$out|" distrib/*.desktop
> -    mkdir -p $out/share/applications
> -    cp -p distrib/*.desktop $out/share/applications/
> -    mkdir -p $out/icons/hicolor/48x48/apps/
> -    cp -p distrib/*.png $out/icons/hicolor/48x48/apps/

I had intended to remove the ad-hoc scripts below, but removing the *.desktop stuff is an oversight. I can add this back.

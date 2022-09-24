From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Sat, 24 Sep 2022 01:49:20 +0000
Message-ID: <182618.rc979138246@nixpkgs.nixlore.dev>
In-Reply-To: <182618.rc979138165@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev> <182618.rc979138165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#discussion_r979138246
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatty/default.nix b/pkgs/applications/networking/instant-messengers/chatty/default.nix
> @@ -87,5 +87,7 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ dotlambda tomfitzhenry ];
>      platforms = platforms.linux;
> +    # Requires upgrade to libsoup3

https://source.puri.sm/Librem5/chatty/-/merge_requests/1134 tracks the release of 0.7.0~alpha .

From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrogen: fix the license
Date: Thu, 22 Apr 2021 09:10:52 +0000
Message-ID: <120154.rc618224018@nixpkgs.nixlore.dev>
In-Reply-To: <120154.rc618217654@nixpkgs.nixlore.dev>
References: <120154@nixpkgs.nixlore.dev> <120154.rc618217654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120154#discussion_r618224018
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hydrogen/default.nix b/pkgs/applications/audio/hydrogen/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Advanced drum machine";
>      homepage = "http://www.hydrogen-music.org";
> -    license = licenses.gpl2Only;
> +    license = licenses.gpl2Plus;

Arf. I fixed the pr message.

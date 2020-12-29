From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 2019-05-29 -> 2020-08-29
Date: Tue, 29 Dec 2020 17:38:07 +0000
Message-ID: <96935.rc549790008@nixpkgs.nixlore.dev>
In-Reply-To: <96935.patch.d6d9eb5593f4@nixpkgs.nixlore.dev>
References: <96935@nixpkgs.nixlore.dev> <96935.patch.d6d9eb5593f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96935#discussion_r549790008
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/ioquake/default.nix b/pkgs/games/quake3/ioquake/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation {
>    meta = with stdenv.lib; {
>      homepage = "https://ioquake3.org/";
>      description = "First person shooter engine based on the Quake 3: Arena and Quake 3: Team Arena";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;

Wasn't sure which one to select, but this one seems the most applicable https://github.com/ioquake/ioq3/blob/05180e32dcfb9a4552e1b9652b56127248a9950c/COPYING.txt

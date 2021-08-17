From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpg123: Refactor, 1.26.5 -> 1.28.2
Date: Tue, 17 Aug 2021 20:53:26 +0000
Message-ID: <134349.rc690714973@nixpkgs.nixlore.dev>
In-Reply-To: <134349.rc689812634@nixpkgs.nixlore.dev>
References: <134349@nixpkgs.nixlore.dev> <134349.rc689812634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134349#discussion_r690714973
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -43,8 +65,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Fast console MPEG Audio Player and decoder library";
>      homepage = "https://mpg123.org";
> -    license = licenses.lgpl21;
> -    maintainers = [ maintainers.ftrvxmtrx ];
> +    license = licenses.lgpl21Only;

Hence the change, yes.

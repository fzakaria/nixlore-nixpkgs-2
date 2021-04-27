From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmmp: switch from ffmpeg_3 to ffmpeg
Date: Tue, 27 Apr 2021 11:25:55 +0000
Message-ID: <120771.rc621116810@nixpkgs.nixlore.dev>
In-Reply-To: <120771.rc621103654@nixpkgs.nixlore.dev>
References: <120771@nixpkgs.nixlore.dev> <120771.rc621103654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120771#discussion_r621116810
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qmmp/default.nix b/pkgs/applications/audio/qmmp/default.nix
> @@ -54,7 +54,7 @@ mkDerivation rec {
>    meta = with lib; {
>      description = "Qt-based audio player that looks like Winamp";
>      homepage = "http://qmmp.ylsoftware.com/";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Plus;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.bjornfor ];
>      repositories.svn = "http://qmmp.googlecode.com/svn/";

Fixed.

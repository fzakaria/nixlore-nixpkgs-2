From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {id3lib,game-music-emu,mpd,a52dec,yabai,handbrake,cmus}: fix on aarch64-darwin
Date: Tue, 16 Nov 2021 18:01:43 +0000
Message-ID: <137942.rc750532547@nixpkgs.nixlore.dev>
In-Reply-To: <137942.patch.b725cd70c941@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev> <137942.patch.b725cd70c941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942#discussion_r750532547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -46,27 +48,18 @@
> [...]
>      extraPostFetch = ''
>        echo "DATE=$(date +"%F %T %z" -r $out/NEWS.markdown)" > $out/version.txt
>      '';
>    };
>  
> -  # Remove with a release after 1.3.3
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

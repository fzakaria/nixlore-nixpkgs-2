From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 21.09.20 -> 22.10.25
Date: Tue, 22 Nov 2022 09:04:24 +0000
Message-ID: <201905.rc1029048064@nixpkgs.nixlore.dev>
In-Reply-To: <201905.rc1027088797@nixpkgs.nixlore.dev>
References: <201905@nixpkgs.nixlore.dev> <201905.rc1027088797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201905#discussion_r1029048064
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -14,65 +16,59 @@
> [...]
>      sed "s_/usr/bin/nice_''${NICE}_" -i src/jobs/meltjob.cpp src/jobs/ffmpegjob.cpp
>    '';
>  
>    qtWrapperArgs = [
> -    "--prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1"
> -    "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"
>      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ jack1 SDL2 ]}"
> -    "--prefix PATH : ${mlt}/bin"

Thanks. I'll try to have a look, can you better describe where the filters are supposed to appear so that I can check for them?

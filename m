From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: set meta.mainProgram
Date: Mon, 22 Nov 2021 13:43:56 +0000
Message-ID: <146880.rc754291446@nixpkgs.nixlore.dev>
In-Reply-To: <146880.patch.4459b35304df@nixpkgs.nixlore.dev>
References: <146880@nixpkgs.nixlore.dev> <146880.patch.4459b35304df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146880#discussion_r754291446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/wrapper.nix b/pkgs/applications/video/mpv/wrapper.nix
> @@ -79,6 +79,8 @@ let
>          rm "$out/Applications/mpv.app/Contents/MacOS/mpv"
>          makeWrapper "${mpv}/Applications/mpv.app/Contents/MacOS/mpv" "$out/Applications/mpv.app/Contents/MacOS/mpv" ${mostMakeWrapperArgs}
>        '';
> +
> +      meta.mainProgram = "mpv";

This should probably just inherit the other meta tags, too.

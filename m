From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2019-02-09
Date: Thu, 15 Apr 2021 07:36:41 +0000
Message-ID: <119469.rc613827409@nixpkgs.nixlore.dev>
In-Reply-To: <119469.rc613626887@nixpkgs.nixlore.dev>
References: <119469@nixpkgs.nixlore.dev> <119469.rc613626887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119469#discussion_r613827409
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
> @@ -1,4 +1,21 @@
> [...]
> +, pyroute2
> +, requests
> +, setproctitle
> +, setuptools
> +, zeroconf
>  , mp3Support ? true, lame ? null
>  , opusSupport ? true, opusTools ? null
>  , faacSupport ? false, faac ? null

Why these 3 and not the rest?

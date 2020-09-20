From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Sun, 20 Sep 2020 01:48:14 +0000
Message-ID: <96987.rc491640692@nixpkgs.nixlore.dev>
In-Reply-To: <96987.rc482761914@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev> <96987.rc482761914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#discussion_r491640692
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
> @@ -1,23 +1,24 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook ];
> +  propagatedBuildInputs = [ audiofile libtiff ];
> +
>    meta = {
>      description = "A portable and modular SIP User-Agent with audio and video support";
> -    homepage = "http://www.creytiv.com/baresip.html";
> +    homepage = "https://github.com/freeswitch/spandsp";
>      platforms = with stdenv.lib.platforms; linux;

Have you tested this? I don't really have any way to test this.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: 0.21.25 -> 0.22
Date: Thu, 01 Oct 2020 15:57:07 +0000
Message-ID: <98869.rc498353567@nixpkgs.nixlore.dev>
In-Reply-To: <98869.patch.7c1ce3b1e606@nixpkgs.nixlore.dev>
References: <98869@nixpkgs.nixlore.dev> <98869.patch.7c1ce3b1e606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98869#discussion_r498353567
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -193,7 +197,7 @@ in
>      "yajl" "sqlite"
>      "soundcloud" "qobuz" "tidal"
>    ] ++ lib.optionals stdenv.isLinux [
> -    "alsa" "systemd" "syslog"
> +    "alsa" "systemd" "syslog" /*"io_uring"*/

Lucky I got thorough it once more, this needs to be uncommented.

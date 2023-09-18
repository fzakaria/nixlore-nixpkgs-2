From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink-twitch-gui-bin: 2.1.0 -> 2.4.1
Date: Mon, 18 Sep 2023 13:39:53 +0000
Message-ID: <191564.rc1328746640@nixpkgs.nixlore.dev>
In-Reply-To: <191564.rc973586420@nixpkgs.nixlore.dev>
References: <191564@nixpkgs.nixlore.dev> <191564.rc973586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191564#discussion_r1328746640
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
> @@ -39,14 +39,14 @@ let
> [...]
>      url = "https://github.com/streamlink/${basename}/releases/download/v${version}/${basename}-v${version}-${arch}.tar.gz";
>      hash =
>        if arch == "linux64"
>        then
> -        "sha256-kfCGhIgKMI0siDqnmIHSMk6RMHFlW6uwVsW48aiRua0="
> +        "sha256-XP85M74zPZRnjBfECBmT9Dp3NGcozQ2r6dojRTBGUmw="
>        else
>          "sha256-+jgTpIYb4BPM7Ixmo+YUeOX5OlQlMaRVEXf3WzS2lAI=";

oh I see, sorry if I was a bit harsh, I thought you were the package maintainer.

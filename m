From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlink: 1.5.0 -> 2.0.0, streamlink-twitch-gui-bin: 1.10.0 -> 1.11.0
Date: Mon, 04 Jan 2021 16:04:30 +0000
Message-ID: <108370.rc551407672@nixpkgs.nixlore.dev>
In-Reply-To: <108370.patch.1dbc32c038d1@nixpkgs.nixlore.dev>
References: <108370@nixpkgs.nixlore.dev> <108370.patch.1dbc32c038d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108370#discussion_r551407672
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/streamlink/default.nix b/pkgs/applications/video/streamlink/default.nix
> @@ -1,21 +1,42 @@
> -{ stdenv, pythonPackages, fetchFromGitHub, rtmpdump, ffmpeg_3 }:
> +{ lib
> +, pythonPackages
> +, fetchFromGitHub
> +, rtmpdump
> +, ffmpeg_3

Doesn't it build with `ffmpeg` :thinking: ?

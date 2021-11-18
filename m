From: "bastimeyer" <bastimeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 2.4.0 -> 3.0.1
Date: Thu, 18 Nov 2021 11:33:13 +0000
Message-ID: <146461.rc752154953@nixpkgs.nixlore.dev>
In-Reply-To: <146461.patch.74c99a1c825a@nixpkgs.nixlore.dev>
References: <146461@nixpkgs.nixlore.dev> <146461.patch.74c99a1c825a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146461#discussion_r752154953
X-GitHub-Login: bastimeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/streamlink/default.nix b/pkgs/applications/video/streamlink/default.nix
> @@ -22,26 +22,21 @@ python3Packages.buildPythonApplication rec {
> [...]
>      requests
> -    iso-639
> -    iso3166
>      websocket-client
> -    isodate
> -    lxml
>    ]) ++ [
>      rtmpdump

The RTMPDump dependency has been removed in 3.0.0

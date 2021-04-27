From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Tue, 27 Apr 2021 15:20:26 +0000
Message-ID: <120802.rc621316598@nixpkgs.nixlore.dev>
In-Reply-To: <120802.rc620931678@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.rc620931678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r621316598
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -46,71 +46,76 @@ assert alsaSupport -> (alsaLib != null);
> [...]
>      intltool
> +    pkg-config
>    ];
>  
> -  buildInputs = with lib; [
> -    libX11
> -    wxGTK
> +  buildInputs = [

Already done at the top.

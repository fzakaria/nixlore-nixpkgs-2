From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vdrPlugins: update 2023-07
Date: Fri, 04 Aug 2023 14:55:03 +0000
Message-ID: <246036.rc1284528923@nixpkgs.nixlore.dev>
In-Reply-To: <246036.rc1281681923@nixpkgs.nixlore.dev>
References: <246036@nixpkgs.nixlore.dev> <246036.rc1281681923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246036#discussion_r1284528923
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/nopacity/default.nix b/pkgs/applications/video/vdr/nopacity/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  buildInputs = [ vdr graphicsmagick ];
> +
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;
> +    description = "nOpacity is a highly customizable native true color skin for the Video Disc Recorder";

Thanks, added to commit

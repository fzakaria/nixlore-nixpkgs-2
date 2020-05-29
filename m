From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Fri, 29 May 2020 18:38:42 +0000
Message-ID: <89175.rc432668165@nixpkgs.nixlore.dev>
In-Reply-To: <89175.rc432637044@nixpkgs.nixlore.dev>
References: <89175@nixpkgs.nixlore.dev> <89175.rc432637044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89175#discussion_r432668165
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/ffmpeg_harvid.nix b/pkgs/applications/audio/ardour/ffmpeg_harvid.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A link to ffmpeg 2 under a different name, needed for Ardour format conversion";
> +    longDescription = ''
> +      Two binaries called ffmpeg_harvid and ffprobe_harvid are part of http://x42.github.io/harvid/,
> +      which Ardpour uses for it's video timeline, but also some other file format conversions.
> +      If you don't need the video timeline, this pkg will enable format conversion.

`grep -r ffmpeg_harvid /nix/store/16y7dp5yzy2szf6s3a6lh9rybvgja4c5-ardour` seems to not find any other places

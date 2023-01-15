From: "pinn3" <pinn3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: acxi
Date: Sun, 15 Jan 2023 23:20:36 +0000
Message-ID: <210939.c1383282107@nixpkgs.nixlore.dev>
In-Reply-To: <210939@nixpkgs.nixlore.dev>
References: <210939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210939#issuecomment-1383282107
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes you're completely right. It was even mentioned just below the section of the readme that I linked, my bad!

Seems like all of these binaries are already packaged:

- `/usr/bin/flac`, `/usr/bin/metaflac` -> `pkgs.flac`
- `/usr/bin/ffmpeg`, `/usr/bin/ffprobe` -> `pkgs.ffmpeg`
- `/usr/bin/lame` -> `pkgs.lame`
- `/usr/bin/oggenc` -> `pkgs.vorbis-tools`
- `/usr/bin/opusenc` -> `pkgs.opusTools`
- `/usr/bin/md5sum` -> `pkgs.coreutils` 

Might be worth mentioning that there is a path to `curl` in the script as well, but it's only used for the self-update functionality so it should not be very relevant in a nix environment

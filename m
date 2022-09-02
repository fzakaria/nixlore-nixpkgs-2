From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yt-dlp` won't build on a headless box
Date: Fri, 02 Sep 2022 17:22:02 +0000
Message-ID: <179938.c1235742572@nixpkgs.nixlore.dev>
In-Reply-To: <179938@nixpkgs.nixlore.dev>
References: <179938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179938#issuecomment-1235742572
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wild speculation: ffmpeg needs a GUI for ffplay
edit:
pkgs/development/libraries/ffmpeg/generic.nix: `"--disable-ffplay"`


&rarr; add package `ffmpeg-headless`?
similar: [ffmpeg-headless](https://aur.archlinux.org/packages/ffmpeg-headless) in AUR

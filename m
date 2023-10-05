From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-5217 (libvpx heap buffer overflow) tracking
Date: Thu, 05 Oct 2023 10:30:12 +0000
Message-ID: <258048.c1748619974@nixpkgs.nixlore.dev>
In-Reply-To: <258048@nixpkgs.nixlore.dev>
References: <258048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1748619974
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any place to see why individual packages were flagged? All of the seashell links are broken, presumably expired. I'm a maintainer for obs-studio, and can't find them vendoring libvpx— rather it's used via libavcodec, from ffmpeg, which pulls in libvpx from Nixpkgs.

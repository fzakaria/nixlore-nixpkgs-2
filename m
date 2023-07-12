From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: merge with ffmpeg-full
Date: Wed, 12 Jul 2023 08:38:07 +0000
Message-ID: <211834.c1632088301@nixpkgs.nixlore.dev>
In-Reply-To: <211834@nixpkgs.nixlore.dev>
References: <211834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211834#issuecomment-1632088301
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how, but this change broke the reproduction of video4linux2 streams in mpv.
If you have a webcam you simply confirm this by `mpv /dev/video0`. I'd like to get this back because it's very useful.

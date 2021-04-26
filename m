From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: use ffmpeg instead of ffmpeg_3
Date: Mon, 26 Apr 2021 08:10:24 +0000
Message-ID: <120611.c826611662@nixpkgs.nixlore.dev>
In-Reply-To: <120611@nixpkgs.nixlore.dev>
References: <120611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120611#issuecomment-826611662
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In the future ffmpegthumbnailer itself should be updated to not use deprecated functionality.
> 
> Which functionality are you talking about?

Oh, nothing from nixpkgs. I mean internally it uses things like `avcodec_decode_video2()`, which is long deprecated.

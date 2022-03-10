From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Fix NVENC, NVDEC acceleration
Date: Thu, 10 Mar 2022 22:01:04 +0000
Message-ID: <163491.c1064544800@nixpkgs.nixlore.dev>
In-Reply-To: <163491@nixpkgs.nixlore.dev>
References: <163491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163491#issuecomment-1064544800
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your feedback @D4Delta!
> 
> Strangely, this PR works fine for me. I would proceed with removing `PrivateDevices` so in this way we'll not have to whitelist devices as we go.

Weird, how are you testing it? I personally have set NVENC the following way

- [X] H264 
- [X] HEVC
- [X] MPEG2
- [X] MPEG4
- [ ] VP8
- [X] VP9
- [X] Enable 10-bit hardware decoding for HEVC
- [ ] Enable 10-bit hardware decoding for VP9
- [X] Enable enhanced NVDEC decoder
- [X] Enable hardware encoding
- [ ] Enable HEVC encoding
- [ ] Enable Tone mapping

And then I try to open a random video, and when it doesn't work I get a "Playback Error" in jellyfin

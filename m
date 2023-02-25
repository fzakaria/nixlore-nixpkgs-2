From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] ffmpeg-5: fix Vulkan builds
Date: Sat, 25 Feb 2023 18:45:44 +0000
Message-ID: <218281.r1314553662@nixpkgs.nixlore.dev>
In-Reply-To: <218281@nixpkgs.nixlore.dev>
References: <218281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218281#pullrequestreview-1314553662
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, build and ran a ffmpeg concat command.

`ffmpeg -f concat -safe 0 -i [videos].txt -c copy video.mp4`

```
ffmpeg -version          Sat 25 Feb 2023 12:45:57 PM CST
ffmpeg version 5.1.2 Copyright (c) 2000-2022 the FFmpeg developers
built with gcc 12.2.0 (GCC)
```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>

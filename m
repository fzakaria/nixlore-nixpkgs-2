From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: init at 0.0.6
Date: Tue, 13 Dec 2022 11:29:20 +0000
Message-ID: <200179.c1348289563@nixpkgs.nixlore.dev>
In-Reply-To: <200179@nixpkgs.nixlore.dev>
References: <200179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200179#issuecomment-1348289563
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also an issue with finding GStreamer. I just tried to play back a video which crashed the application.
```
2022/12/13 12:26:53 got unknown image type "video/mp4", continuing anyway
2022/12/13 12:26:53 Error: GStreamer-Play: GstPlay: 'playbin' element not found, please check your setup
Trace/breakpoint trap
```

Upstream just includes all the plugins: https://github.com/diamondburned/gtkcord4/blob/d3b96395d8adb0244071ff3ba966680cb6facda0/.nix/base.nix#L13-L17

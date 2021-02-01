From: "zachlatta" <zachlatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Mon, 01 Feb 2021 03:57:03 +0000
Message-ID: <104885.c770546801@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-770546801
X-GitHub-Login: zachlatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it's worth adding, video playback on Chromium in Wayland works fine for me when using the `amdgpu` video drivers.

On my laptop that's using the internal Intel GPU, videos won't play and I get the errors others are mentioning above unless I run with `--disable-gpu-memory-buffer-video-frames`. If I use that flag, video playback works.

I am on NixOS stable. 20.09.

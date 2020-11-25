From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Wed, 25 Nov 2020 16:57:41 +0000
Message-ID: <104885.c733829106@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-733829106
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I wonder if the issue is related to the graphics card / drivers you're using. I'm also using `nixos-21.03pre253635.2247d824fe0` and the video plays perfectly at 2160p60. I'm using a Radeon RX 590 with Mesa 20.2.2.

This is the only output I'm getting from chromium:
```
amdgpu: os_same_file_description couldn't determine if two DRM fds reference the same file description.
If they do, bad things may happen!
[9160:9160:1125/114224.038224:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
```

I'm also running it under sway, but I don't think that would make a difference.

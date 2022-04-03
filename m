From: "DolphinChips" <DolphinChips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL programs segfault when used in combination with AMD GPUs
Date: Sun, 03 Apr 2022 12:19:58 +0000
Message-ID: <166315.c1086855669@nixpkgs.nixlore.dev>
In-Reply-To: <166315@nixpkgs.nixlore.dev>
References: <166315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166315#issuecomment-1086855669
X-GitHub-Login: DolphinChips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did previous versions work on that system?

Didn't try, if you know how easy way to get older version of ROCm without having to change nixpkgs' version, let me know

> Also are you using amdgpu or amdgpu-pro drivers?

I'm using amdgpu, I did try amdgpu-pro, but X11 was glitched with it nor `clinfo` listed any available devices (although it didn't segfault!)

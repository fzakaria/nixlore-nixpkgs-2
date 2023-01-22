From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Sun, 22 Jan 2023 12:44:15 +0000
Message-ID: <207552.c1399475407@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1399475407
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm not even getting sddm to show up with nixos-unstable and the llvm15 override shown here. With `amdgpu` in `services.xserver.videoDrivers` I get a frozen black screen with a non-blinking console cursor in the top left corner. With `modesetting` I don't even get that. Also switching to a different vt does not seem to work...

If I set `services.xserver.enabled = false` I get a usable console and mpv with `--vo=gpu-next --gpu-context=drm` does work fine, though.

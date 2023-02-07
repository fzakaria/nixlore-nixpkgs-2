From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 07 Feb 2023 18:11:34 +0000
Message-ID: <207552.c1421235443@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1421235443
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current nixos-unstable and `linuxPackages_testing` it's all peachy, even with `amdgpu`. With 6.2-rc7 instead of the current `linuxPackages_testing` which is 6.2-rc6 I get `EGL_BAD_ALLOC` as soon as I log in to plasma (wayland).

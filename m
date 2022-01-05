From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 21.3.x resulting in flickering on Intel GPUs
Date: Wed, 05 Jan 2022 18:48:18 +0000
Message-ID: <153377.c1005988206@nixpkgs.nixlore.dev>
In-Reply-To: <153377@nixpkgs.nixlore.dev>
References: <153377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153377#issuecomment-1005988206
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also happening on qutebrowser for me, but only on the wayland backend. I have a temporary fix to just launch with `MESA_LOADER_DRIVER_OVERRIDE=llvmpipe`, but this obviously disables the hardware. Works fine though so far for just browsing and work stuff, at least until a proper fix is merged.

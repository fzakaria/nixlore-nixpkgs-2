From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Sun, 01 Oct 2023 07:15:00 +0000
Message-ID: <224332.c1741986629@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1741986629
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with X11 session, worked. wayland, no

In short, NVIDIA is refusing to implement proper support for the new open source GBM protocol which the entire Wayland ecosystem is based on, they want developers to use their proprietary EGL protocol.

Sure you might get some things to work on NVIDIA with various workarounds but it's just not worth wasting time on it.

I switched to AMD and things are working a lot better if you want to use Wayland. AMD's 6xxx and 7xxx GPUs work the best.

Vote with your wallet or stick to X11 with NVIDIA for a couple more years.

From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Fri, 06 Oct 2023 23:59:28 +0000
Message-ID: <224332.c1751512235@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1751512235
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In short, NVIDIA is refusing to implement proper support for the new open source GBM protocol which the entire Wayland ecosystem is based on, they want developers to use their proprietary EGL protocol.

This was the case years ago, but nvidia effective abandoned their eglstreams backend a few years back and started supporting GBM, which has been the case for over a year now.

From: "Kukkerem" <Kukkerem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wavebox: does not build
Date: Mon, 02 Jan 2023 11:48:43 +0000
Message-ID: <203120.c1368876375@nixpkgs.nixlore.dev>
In-Reply-To: <203120@nixpkgs.nixlore.dev>
References: <203120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203120#issuecomment-1368876375
X-GitHub-Login: Kukkerem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working overlay:
https://paste.rs/lQ4

I wanted to contribute it, but I'm a new NixOS user, and I had some uncertainties about the working of this derivation, which I have just found and modified a bit.

The `appimage` format also works locally, but I don't know how to set hardware acceleration for it, so I eventually switched to a proper build.

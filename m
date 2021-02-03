From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Wed, 03 Feb 2021 05:54:06 +0000
Message-ID: <90152.c772252442@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-772252442
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bryanasdev000 as in this scenario, the actual rendering on the client would be via the Intel driver, I don't know if this should still be relevant here.
> I'd expect that if the actual handling of the output and rendering is done via a wayland supported output/driver, that offloading some rendering to nvidia should still be possible? There is not a lot of information available for this topic yet. Even in the arch wiki, no information is available. If prime offloading is not supported at all for nvidia in wayland, this should be added to the documentation.

Yeah, the documentation on this topic is a little bit scarce.

I do not use Wayland but from what I have understood NVIDIA driver did not provide the needed bits to make this (or the driver itself) works on Wayland.

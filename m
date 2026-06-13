From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen resize not working in QEMU/KVM Plasma guest
Date: Sat, 13 Jun 2026 21:56:00 +0000
Message-ID: <239490.c4699908865@nixpkgs.nixlore.dev>
In-Reply-To: <239490@nixpkgs.nixlore.dev>
References: <239490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239490#issuecomment-4699908865
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm talking about the network, the main point of SPICE is to be a remote desktop protocol.
If you're running the VM and client on the same host it may not be that useful, but QXL allows SPICE to greatly optimize the rendering of the content on screen, so that it achieves low latency and bandwidth. It's the only remote desktop protocol I've found that is perfectly usable even on a crappy internet connection.

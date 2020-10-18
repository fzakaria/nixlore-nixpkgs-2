From: "Colecf" <Colecf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Sun, 18 Oct 2020 01:45:29 +0000
Message-ID: <100402.c711104497@nixpkgs.nixlore.dev>
In-Reply-To: <100402@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#issuecomment-711104497
X-GitHub-Login: Colecf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't remove vesa from the defaults. I have an nvidia RTX 3080, and the nix-packaged version of the nvidia driver is currently version 440.100, which doesn't support my card. Vesa is the only video driver that works for me.

Of course, it doesn't support the full display resolution, but its much better to at least get into a functioning version of the desktop as opposed to being locked out and forced to roll back to an earlier nixos generation.

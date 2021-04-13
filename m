From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Tue, 13 Apr 2021 14:30:47 +0000
Message-ID: <119319.c818783167@nixpkgs.nixlore.dev>
In-Reply-To: <119319@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#issuecomment-818783167
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just running `nix-build` on a non-NixOS system, so I have no idea where I would put that.. In `/etc/nix/nix.conf` or so?

Yes, you need to write there - `useSandbox = true;`
I don't know how to reproduce the error on non-NixOS system.

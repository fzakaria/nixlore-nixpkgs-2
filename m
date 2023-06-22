From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 525.116.04 -> 535.54.03
Date: Thu, 22 Jun 2023 16:49:11 +0000
Message-ID: <237818.c1603002250@nixpkgs.nixlore.dev>
In-Reply-To: <237818@nixpkgs.nixlore.dev>
References: <237818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237818#issuecomment-1603002250
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that `nixos-23.05` is still on the `525` branch how about we temporarily introduce an older driver alias for those affected by this issue on unstable, since it appears to be quite specific (multi-monitor, VRR).

Mostly since this driver also introduced 8k support and improved wayland support.

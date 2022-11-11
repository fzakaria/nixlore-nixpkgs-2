From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 515.43.04 -> 525.53
Date: Fri, 11 Nov 2022 14:49:01 +0000
Message-ID: <200706.c1311782695@nixpkgs.nixlore.dev>
In-Reply-To: <200706@nixpkgs.nixlore.dev>
References: <200706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200706#issuecomment-1311782695
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixpkgs-review` would require building quite a few versions of linux, but I verified the following builds succeed and have the `firmware` correctly placed:
- `linuxPackages.nvidia_x11` (old `gsp.bin` firmware format)
- `linuxPackages.nvidia_x11_beta`
- `linuxPackages.nvidia_x11_beta_open`

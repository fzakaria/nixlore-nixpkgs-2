From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PartKeepr
Date: Sun, 25 Feb 2024 21:42:19 +0000
Message-ID: <231025.c1963070723@nixpkgs.nixlore.dev>
In-Reply-To: <231025@nixpkgs.nixlore.dev>
References: <231025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231025#issuecomment-1963070723
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a package request for inventree. [https://github.com/NixOS/nixpkgs/issues/291436](https://github.com/NixOS/nixpkgs/issues/291436) But it is deployed as a bunch of docker containers, so probably pretty hard to package and set up a NixOS module for. So in the meantime my plan is to just deploy the official docker compose file as a NixOS systemd unit which starts the containers at boot.

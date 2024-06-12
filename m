From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Wed, 12 Jun 2024 17:43:40 +0000
Message-ID: <109389.c2163589776@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-2163589776
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not the NixOS source code but the SrvOS source code. They piggyback on the DHCP client of cloud-init. Which we don't ship in NixOS by default. DHCP is definitely still at play

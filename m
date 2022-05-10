From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpdk: 21.11 -> 22.03
Date: Tue, 10 May 2022 06:02:24 +0000
Message-ID: <171648.c1121964568@nixpkgs.nixlore.dev>
In-Reply-To: <171648@nixpkgs.nixlore.dev>
References: <171648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171648#issuecomment-1121964568
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SPDK should be not affected by this vhost-user bugs in DPDK as it has its own implementation for virtio. It mainly uses dpdk to map pci devices into userspace.

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix !enablePrivSep build, nixos/dhcpcd: assert if dhcpcd would crash
Date: Wed, 22 Dec 2021 21:04:20 +0000
Message-ID: <151795.c999879158@nixpkgs.nixlore.dev>
In-Reply-To: <151795@nixpkgs.nixlore.dev>
References: <151795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151795#issuecomment-999879158
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dhcpcd service started working on the virtual machine with PrivSep disabled. Used `jemalloc` memoryAllocator.

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: failed to create initrd secrets with memoryAllocator
Date: Thu, 16 Jul 2020 17:39:02 +0000
Message-ID: <93116.c659564496@nixpkgs.nixlore.dev>
In-Reply-To: <93116@nixpkgs.nixlore.dev>
References: <93116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93116#issuecomment-659564496
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparmor fixed in PR 93288.
Error work with `environment.memoryAllocator.provider = "jemalloc";` and `glibc` `2.31`.
How can fix it?

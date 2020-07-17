From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: failed to create initrd secrets with memoryAllocator
Date: Fri, 17 Jul 2020 07:48:12 +0000
Message-ID: <93116.c659935273@nixpkgs.nixlore.dev>
In-Reply-To: <93116@nixpkgs.nixlore.dev>
References: <93116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93116#issuecomment-659935273
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With
```
environment.memoryAllocator.provider = "scudo";
```
same error

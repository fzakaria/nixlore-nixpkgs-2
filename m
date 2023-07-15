From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened.nix crashes firefox
Date: Sat, 15 Jul 2023 02:46:21 +0000
Message-ID: <243554.c1636633601@nixpkgs.nixlore.dev>
In-Reply-To: <243554@nixpkgs.nixlore.dev>
References: <243554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243554#issuecomment-1636633601
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try a different `environment.memoryAllocator.provider` like libc
https://search.nixos.org/options?channel=23.05&show=environment.memoryAllocator.provider&from=0&size=50&sort=relevance&type=packages&query=environment.memoryAllocator.provider

https://github.com/NixOS/nixpkgs/blob/6e14bcc2d749af230a8b8c5abdba2fb82e42dcb3/nixos/modules/profiles/hardened.nix#L22
Usually that's the part that causes issues AFAIK

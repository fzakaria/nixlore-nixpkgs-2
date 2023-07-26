From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd: 2.4.2 -> 2.4.3
Date: Wed, 26 Jul 2023 09:48:39 +0000
Message-ID: <245327.c1651397407@nixpkgs.nixlore.dev>
In-Reply-To: <245327@nixpkgs.nixlore.dev>
References: <245327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245327#issuecomment-1651397407
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg haven't tested it manually, but if it passes the qemu test it's probably fine. Have you read this comment:
https://github.com/NixOS/nixpkgs/blob/3e01b0434e7a1777b421c1e2571de6cbeaa06656/nixos/modules/services/hardware/keyd.nix#L115-L119
See: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1479471297
It's not mine, so does the new release affect it somehow?

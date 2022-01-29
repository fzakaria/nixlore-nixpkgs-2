From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Sat, 29 Jan 2022 00:53:52 +0000
Message-ID: <156071.c1024775218@nixpkgs.nixlore.dev>
In-Reply-To: <156071@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#issuecomment-1024775218
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, Grub doesn't support bcachefs yet, so I'll just increase the efi partition size and make that ``/mnt/boot``.

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help with creating a ZFS-root ARMv7 image
Date: Sat, 12 Dec 2020 16:32:59 +0000
Message-ID: <97639.c743780697@nixpkgs.nixlore.dev>
In-Reply-To: <97639@nixpkgs.nixlore.dev>
References: <97639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97639#issuecomment-743780697
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes my Ryzen 3600 so slow, it's probably slower than natively building on my RPI2. Don't bother with binfmt unless you need the RAM.

Qemu-user/binfmt is also not perfect, it breaks at least one build.

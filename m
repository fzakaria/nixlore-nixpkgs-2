From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch to specialisation does not work
Date: Wed, 09 Dec 2020 08:26:18 +0000
Message-ID: <92999.c741616183@nixpkgs.nixlore.dev>
In-Reply-To: <92999@nixpkgs.nixlore.dev>
References: <92999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92999#issuecomment-741616183
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shadowrylander you don't need grub's ZFS support to boot with a ZFS root, so long as `/boot` is on a non-ZFS partition (which enables `boot.loader.grub.copyKernels`).

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Tue, 01 Mar 2022 14:49:28 +0000
Message-ID: <161158.c1055524218@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#issuecomment-1055524218
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow people without mips64 hardware to test things, I have put together a `shell.nix` to get you a booted mips64el qemu VM, with the host's `/nix/store` mounted via 9p inside the guest.  Details: https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1055518234

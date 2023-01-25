From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Wed, 25 Jan 2023 12:31:12 +0000
Message-ID: <108984.c1403537051@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1403537051
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[UTM](https://github.com/utmapp/UTM) does support it, is supposedly based on QEMU, is packaged, and we have a NixOS module to support it on its guests https://github.com/NixOS/nixpkgs/pull/202847. If it has a qemu compatible command line it might be close to a drop-in replacement.

> #5241

If it's like qemu, you can set [`qemu.package`](https://nixos.org/manual/nixos/stable/index.html#test-opt-qemu.package) at the test level if you use the [documented entrypoint](https://nixos.org/manual/nixos/stable/index.html#sec-calling-nixos-tests).

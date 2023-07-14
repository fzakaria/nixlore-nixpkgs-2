From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Fri, 14 Jul 2023 14:37:14 +0000
Message-ID: <241373.c1635959932@nixpkgs.nixlore.dev>
In-Reply-To: <241373@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#issuecomment-1635959932
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These do build for me:

Do you mean that you can substitute those packages' dependencies correctly, or that you've tested the builder?

If you're going to use an expression whose linux dependencies haven't been built by hydra yet, you're going to first need a working linux builder to build the dependencies of nikstur's new expression that's not in the cache yet.

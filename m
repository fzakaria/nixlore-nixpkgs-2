From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Thu, 30 Jun 2022 08:33:50 +0000
Message-ID: <168826.c1170928860@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1170928860
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @samueldr that we shouldn't be adding new vendor kernels to Nixpkgs.  We have [nixos-hardware](https://github.com/NixOS/nixos-hardware/) for that sort of thing.  The firmware package is probably okay for Nixpkgs though, and opensbi.

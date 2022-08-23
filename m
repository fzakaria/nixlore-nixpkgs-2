From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: expose EFI prefixes and refactor qemu-vm with it
Date: Tue, 23 Aug 2022 10:10:48 +0000
Message-ID: <187887.c1223855760@nixpkgs.nixlore.dev>
In-Reply-To: <187887@nixpkgs.nixlore.dev>
References: <187887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187887#issuecomment-1223855760
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you add some tests to `passthru.tests` in the `edk2` and `ovmf` packages?
> 
> I assume we already have tests for this, but I don't know.

We do not have direct tests for this, except that using EFI in NixOS tests are using ovmf (and then edk2) indirectly, would you like me to add the indirect tests?

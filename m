From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix build on x86_64-darwin
Date: Mon, 07 Nov 2022 03:23:01 +0000
Message-ID: <199940.c1305032557@nixpkgs.nixlore.dev>
In-Reply-To: <199940@nixpkgs.nixlore.dev>
References: <199940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199940#issuecomment-1305032557
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [full log][1], there’s a message about running out of space. Is that expected?

```
[Errno 28] No space left on device: '/nix/store/dg7z7wnyy2wv1w97vqm946z9fr2y6n0l-initrd-linux-5.15.77/initrd' -> '/boot/efi/nixos/dg7z7wnyy2wv1w97vqm946z9fr2y6n0l-initrd-linux-5.15.77-initrd.efi'
```

[1]: https://logs.nix.ci/?key=nixos/nixpkgs.199940&attempt_id=914a5950-f49f-4e7d-8c78-b2c556198761

From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable EFI_ZBOOT for generic compression support
Date: Sun, 03 Dec 2023 17:20:37 +0000
Message-ID: <239721.c1837543859@nixpkgs.nixlore.dev>
In-Reply-To: <239721@nixpkgs.nixlore.dev>
References: <239721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239721#issuecomment-1837543859
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais Were you able to measure the reduced size? I don't know if I'm holding this wrong but I cannot see anything else than `Image` being produced for aarch64 or riscv64 with the same size.

For reference, some numbers for my Aarch64 cross compiled kernel:
- `Image`: 56M
- `vmlinuz.efi` 15M

This would be really useful for undersized `/boot` partitions.

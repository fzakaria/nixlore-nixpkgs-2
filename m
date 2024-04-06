From: "TotalTaxAmount" <TotalTaxAmount@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virt-Manager: Can't use UEFI in QEMU
Date: Sat, 06 Apr 2024 02:19:15 +0000
Message-ID: <115996.c2040890110@nixpkgs.nixlore.dev>
In-Reply-To: <115996@nixpkgs.nixlore.dev>
References: <115996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115996#issuecomment-2040890110
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue for me, even with the `fd` appended on. It appears the symlinks to: 
- AAVMF_CODE.fd
- AAVMF_VARS.fd
- OVMF_CODE.fd
- OVMF_VARS.fd
All point to non-existent files. I have tried all the workarounds here and nothing seems to make these symlinks correct.

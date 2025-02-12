From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable EFI_ZBOOT for generic compression support
Date: Wed, 12 Feb 2025 11:49:47 +0000
Message-ID: <239721.c2653485739@nixpkgs.nixlore.dev>
In-Reply-To: <239721@nixpkgs.nixlore.dev>
References: <239721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239721#issuecomment-2653485739
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this PR as is doesn't do anything as we still `make install` the _uncompressed_ kernel I think? We need to make sure we do `make vmlinuz.efi` as opposed to `make Image` on aarch64

https://github.com/NixOS/nixpkgs/pull/287122 fixes that iirc

From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.15 -> 3.0.18
Date: Tue, 17 Oct 2023 11:39:12 +0000
Message-ID: <238494.c1766236185@nixpkgs.nixlore.dev>
In-Reply-To: <238494@nixpkgs.nixlore.dev>
References: <238494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238494#issuecomment-1766236185
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~How about merging this? systemd-boot no longer depends on gnu-efi (see fe6e29938174d1548bdcf02e0100824b272442ed), so the potential issues mentioned above are probably no longer relevant.~~

EDIT: Okay, it turns out that gnu-efi .17 is indeed broken on aarch64.

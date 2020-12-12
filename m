From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Sat, 12 Dec 2020 16:15:17 +0000
Message-ID: <97145.c743778472@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-743778472
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks for working on this!

>     * getting the zstd and lz4 tests working (I've spent about 15min on this and it's not clear to me why the kernel isn't recognising the resulting initramfs but don't have much motivation to pursue this further). If you'd like to contribute to the former, I'd welcome it; if not, I'd suggest just removing the support for `$motivated_person` to add at a later point in time.
> 

Stupid question, did you try with a recent enough kernel (i.e. `zstd` is supported since version 5.9)?
Also for `lz4` you need to pass the `-l` option (the **l**egacy format) for the kernel to be able to decompress it.

From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Linux kernel updates 2022-12-23
Date: Thu, 29 Dec 2022 18:04:52 +0000
Message-ID: <207392.c1367498486@nixpkgs.nixlore.dev>
In-Reply-To: <207392@nixpkgs.nixlore.dev>
References: <207392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207392#issuecomment-1367498486
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a remind, there's a known BTRFS bug in 6.1.1 which forced switch to readonly after a lot of disk writes. Though it's a false alarm and should cause no corruption on disk. It's somewhat not rare and there are a few people (around me) have encountered it.
https://lore.kernel.org/linux-btrfs/CABXGCsNzVxo4iq-tJSGm_kO1UggHXgq6CdcHDL=z5FL4njYXSQ@mail.gmail.com/

There is already a patch but it seems not being merged yet.

From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm_crb: probe of MSFT0101:00 failed with error 378
Date: Sun, 20 Aug 2023 12:14:54 +0000
Message-ID: <250166.c1685269297@nixpkgs.nixlore.dev>
In-Reply-To: <250166@nixpkgs.nixlore.dev>
References: <250166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250166#issuecomment-1685269297
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use tpm + luks, but recently when the kernel updating to 6.4.11, the `tpm_crb` can't find `tpm` devices. And, if I switch to old kernel like 6.1, it can't work too.

All bugfix patches will be backported to all maintenance branches, so the latest version of both the 6.4 and 6.1 branches has the same buggy commit. If you meet some bug and want to roll back to dig out the problem, you should roll back to the last working version you have used, rather than a version that looks older.

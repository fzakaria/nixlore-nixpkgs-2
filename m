From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: remove nixpkgs commit rev from initrd
Date: Sat, 24 Jun 2023 05:58:07 +0000
Message-ID: <237823.c1605280958@nixpkgs.nixlore.dev>
In-Reply-To: <237823@nixpkgs.nixlore.dev>
References: <237823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237823#issuecomment-1605280958
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> This avoids unnecessary initrd rebuilds when nothing in the initrd would have changed aside from the nixpkgs revision. I'm not actually sure how much this realistically saves for the average person but I mean, it's probably non-zero?

Well most importantly this saves precious space on the boot / EFI partition, right?

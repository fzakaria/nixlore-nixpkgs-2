From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: debug output is unreproducible
Date: Wed, 05 Apr 2023 07:39:21 +0000
Message-ID: <201143.c1497055940@nixpkgs.nixlore.dev>
In-Reply-To: <201143@nixpkgs.nixlore.dev>
References: <201143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201143#issuecomment-1497055940
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the problem with `nix-build '<nixpkgs>' -A grub2.debug --check --keep-failed`

Or also: `nix-build /nix/store/hash-for-grub-2.06.drv\!debug --check --keep-failed`

From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Wed, 20 Apr 2022 18:28:46 +0000
Message-ID: <164064.c1104289420@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1104289420
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried latest nixpkgs-unstable with and without OVMFFull, with old vms and brand new vms, and in all cases I still have the original problem.  I can only get it to work by downgrading edk2.

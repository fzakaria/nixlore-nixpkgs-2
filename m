From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Wed, 27 Dec 2023 18:40:04 +0000
Message-ID: <164064.c1870542470@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1870542470
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mannp It broke for you with `pkgs.OVMF.fd`? Basic OVMF wasn't changed; just OVMFFull...

Strange, I lost opengl and 3d after this update. I had commented out full as it was previously broken for me.

Will try some options again.

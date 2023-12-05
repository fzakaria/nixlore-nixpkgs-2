From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Tue, 05 Dec 2023 18:38:42 +0000
Message-ID: <164064.c1841395366@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1841395366
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this again with `pkgs.OVMFFull.fd` on a new system, with a new nvidia gpu, and I still have exactly the same problem as before; it only works if I override the attribute and disable the `csmSupport` attribute.  I'm going to try submitting a pull request to add an "OVMFSecure" entry to make it easier to config a windows 11 vm out of the box.

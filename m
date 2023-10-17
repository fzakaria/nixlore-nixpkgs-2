From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Tue, 17 Oct 2023 13:09:32 +0000
Message-ID: <225912.c1766387595@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1766387595
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ubuntu.com/server/docs/gpu-virtualization-with-qemu-kvm or https://wiki.archlinux.org/title/PCI_passthrough_via_OVMF covers it pretty well.

The required qemu arguments can be set through https://search.nixos.org/options?channel=23.05&show=virtualisation.qemu.options and in theory that would be enough to bind the gpu to the VM.

However there is little documentation about other requirements so it might take some trial and error to get it to work.

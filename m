From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virt-Manager: Can't use UEFI in QEMU
Date: Thu, 07 Sep 2023 10:47:34 +0000
Message-ID: <115996.c1709931532@nixpkgs.nixlore.dev>
In-Reply-To: <115996@nixpkgs.nixlore.dev>
References: <115996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115996#issuecomment-1709931532
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, the QEMU/KVM session doesn't provide a UEFI option.

virtualization is enabled in configuration.nix, virt-manager is installed via home-manager. All of my VMs in virt-manager are under "QEMU/KVM", and the files `/run/libvirt/nix-ovmf/OVMF_CODE.fd` and `/run/libvirt/nix-ovmf/OVMF_VARS.fd` do exist.

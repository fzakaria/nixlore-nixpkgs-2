From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: disable util-linux on darwin
Date: Mon, 22 May 2023 16:35:27 +0000
Message-ID: <233431.c1557546758@nixpkgs.nixlore.dev>
In-Reply-To: <233431@nixpkgs.nixlore.dev>
References: <233431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233431#issuecomment-1557546758
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233431` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- collectd
- nixops_unstable
- perl534Packages.SysVirt
- perl534Packages.SysVirt.devdoc
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- rubyPackages_2_7.ruby-libvirt
- virt-manager-qt

  17 packages built:

- appvm
- docker-machine-kvm
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- python310Packages.libvirt
- python310Packages.libvirt.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_1.ruby-libvirt)
- rubyPackages_3_0.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- virt-manager
- virt-manager.dist
- virt-viewer

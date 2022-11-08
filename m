From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix running EFI VM images on aarch64-darwin
Date: Tue, 08 Nov 2022 01:23:53 +0000
Message-ID: <200106.c1306478672@nixpkgs.nixlore.dev>
In-Reply-To: <200106@nixpkgs.nixlore.dev>
References: <200106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200106#issuecomment-1306478672
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 200106` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- collectd
- perl534Packages.SysVirt
- perl536Packages.SysVirt
- python310Packages.guestfs
- python39Packages.guestfs
- virt-manager-qt

  12 packages built:

- appvm
- docker-machine-kvm
- libvirt
- libvirt-glib
- nixops_unstable
- python310Packages.libvirt
- python39Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_3_0.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- virt-manager
- virt-viewer

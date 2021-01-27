From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: 6.8.0 -> 7.0.0
Date: Wed, 27 Jan 2021 20:32:53 +0000
Message-ID: <110874.c768558813@nixpkgs.nixlore.dev>
In-Reply-To: <110874@nixpkgs.nixlore.dev>
References: <110874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110874#issuecomment-768558813
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

happy to see nixpkgs' libvirt catcing up after remaining stalled for so long

Nixpkgs-review
```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/110874

1 package failed to build:
libvmi

30 packages built:
collectd collectd-data docker-machine-kvm docker-machine-kvm2 gnome3.gnome-boxes haskellPackages.libvirt-hs libguestfs libvirt libvirt-glib minikube minishift perl530Packages.SysVirt perl532Packages.SysVirt python37Packages.guestfs python37Packages.libvirt python38Packages.guestfs python38Packages.libvirt python39Packages.guestfs python39Packages.libvirt rubyPackages.ruby-libvirt rubyPackages_2_5.ruby-libvirt rubyPackages_2_7.ruby-libvirt terraform-full terraform-providers.libvirt vagrant virt-manager virt-manager-qt virt-top virt-viewer virtlyst
```
but libvmi already fails on nixos-unstable (due to xen failing ?). I haven't tried to start the service but it looks ok

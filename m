From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add support for usb redirection
Date: Sat, 12 Dec 2020 16:37:41 +0000
Message-ID: <106595.c743781291@nixpkgs.nixlore.dev>
In-Reply-To: <106595@nixpkgs.nixlore.dev>
References: <106595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106595#issuecomment-743781291
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh indeed I had not seen this option (it's not in 20.09...). I checked and this works.
What about adding `virtualisation.spiceUSBRedirection.enable = mkDefault true` in the libvirtd module ? The functionnality is exposed in vm-manager so I'd expect it to work out of the box...

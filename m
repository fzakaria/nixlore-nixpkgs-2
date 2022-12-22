From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xe-guest-utilities: 6.2.0 -> 7.30.0
Date: Thu, 22 Dec 2022 08:01:52 +0000
Message-ID: <206286.c1362528344@nixpkgs.nixlore.dev>
In-Reply-To: <206286@nixpkgs.nixlore.dev>
References: <206286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206286#issuecomment-1362528344
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is blocking `nixos-unstable` via https://hydra.nixos.org/build/202791749
> /nix/store/pqxskw317983mr00kijbv5iwl6gnhwj3-udev-rules/**z10_xen-vcpu-hotplug.rules** (originally from /nix/store/1vnh2fj8gisln198hcz0z0wnggypdj9b-xe-guest-utilities-7.30.0/etc/udev/rules.d/z10_xen-vcpu-hotplug.rules) **contains references to /bin/sh**.

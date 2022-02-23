From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 23 Feb 2022 21:19:36 +0000
Message-ID: <140792.c1049226051@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-1049226051
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for `virtiofs` which requires `root`...
Well, nix build also requires `root` - either directly or with help of `nix-daemon` running under `root`.
So `nix-daemon` could setup `virtiofs` on request, just like does the daemon of `libvirt`.

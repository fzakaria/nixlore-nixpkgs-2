From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: session-mode libvirt can't always find /run/libvirt/nix-helpers/qemu-bridge-helper
Date: Tue, 24 May 2022 08:19:02 +0000
Message-ID: <165897.c1135558079@nixpkgs.nixlore.dev>
In-Reply-To: <165897@nixpkgs.nixlore.dev>
References: <165897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165897#issuecomment-1135558079
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, happy to find this, it would have taken me a long time to figure out I needed to run `systemctl start libvirtd` first.

Can't the sudo wrapper point to the file in the nix store?

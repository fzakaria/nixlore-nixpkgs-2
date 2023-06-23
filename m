From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use cfg.host.pkgs
Date: Fri, 23 Jun 2023 22:30:08 +0000
Message-ID: <238596.c1605060276@nixpkgs.nixlore.dev>
In-Reply-To: <238596@nixpkgs.nixlore.dev>
References: <238596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238596#issuecomment-1605060276
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> *HOWEVER*, I had to also wipe the old `nixos.qcow2` image before it worked again.

I noticed recently that you have to do this when changing the disk space option too. I really wish the qemu-vm stuff would recognize when something changes that requires wiping the image, but that seems orthogonal to this particular issue.

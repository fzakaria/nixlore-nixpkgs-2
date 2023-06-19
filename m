From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use persistent block device names
Date: Mon, 19 Jun 2023 10:15:12 +0000
Message-ID: <236656.c1596913212@nixpkgs.nixlore.dev>
In-Reply-To: <236656@nixpkgs.nixlore.dev>
References: <236656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236656#issuecomment-1596913212
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `darwin.builder`; `mkfs.ext4` cannot be run on Darwin hosts. I don't see any way to make it work with this approach off the top of my head (other than maybe making it not depend on disk images at all?).

cc @Gabriella439

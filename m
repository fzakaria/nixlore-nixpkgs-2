From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use persistent block device names
Date: Mon, 19 Jun 2023 10:21:09 +0000
Message-ID: <236656.c1596921412@nixpkgs.nixlore.dev>
In-Reply-To: <236656@nixpkgs.nixlore.dev>
References: <236656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236656#issuecomment-1596921412
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, after reading the commit more, maybe it's as simple as turning off `useDefaultFilesystems` and using `autoFormat`? I thought the `mkfs.ext4` was being added unconditionally.

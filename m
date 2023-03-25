From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Sat, 25 Mar 2023 19:34:57 +0000
Message-ID: <207039.c1483904922@nixpkgs.nixlore.dev>
In-Reply-To: <207039@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#issuecomment-1483904922
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorted out:

- Amazon failure seems related to OOM
- Bootspec failure seems unrelated
- LUKS failing
- ZFS failing

I am working on fixing ZFS as it requires to disentangle the new "persistBootDevice" / tmpfs root device API.

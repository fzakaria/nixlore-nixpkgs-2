From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 01 Nov 2021 17:08:52 +0000
Message-ID: <140792.c956416832@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-956416832
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Raising the `max_output_size`

This may be a hard sell.

> if the disk image would end up in the cache even though it's not part of the final closure?

Not 100% sure, but I believe it caches everything it builds. You generally don't want to throw away your tools.

From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: Fix: `resize2fs -M' can leave insufficient slack
Date: Mon, 31 May 2021 21:13:52 +0000
Message-ID: <125121.c851684259@nixpkgs.nixlore.dev>
In-Reply-To: <125121@nixpkgs.nixlore.dev>
References: <125121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125121#issuecomment-851684259
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The uncompressed `.img` files always have exactly the same size, as the recipe does **not** truncate them to match the resized filesystem:

Right, so my main concern here ends up being a no-op. (Though as I write this I realize it wasn't much of a real concern that really mattered...)

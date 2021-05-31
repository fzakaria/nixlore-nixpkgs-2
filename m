From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: Fix: `resize2fs -M' can leave insufficient slack
Date: Mon, 31 May 2021 20:18:33 +0000
Message-ID: <125121.c851669213@nixpkgs.nixlore.dev>
In-Reply-To: <125121@nixpkgs.nixlore.dev>
References: <125121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125121#issuecomment-851669213
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How big is the uncompressed ext4 image before/after the change?

Though this change is probably fine either way since it does not change the API of the image builder.

In practice we really need to take the time to do the unification work of all the various bespoke image building code into a common interface.

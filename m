From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: Unable to compile VirtualBox kernel modules with kernel 5.10
Date: Tue, 29 Dec 2020 19:17:40 +0000
Message-ID: <107648.c752211690@nixpkgs.nixlore.dev>
In-Reply-To: <107648@nixpkgs.nixlore.dev>
References: <107648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107648#issuecomment-752211690
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meantime I will look for the possibility of using an IF for kernel versions >= 5.10 and applying the patch only to them.

Patches should be applied unconditionally (so they fail loudly when they don't apply), not only in corner cases. They of course then needs to be written to work with both kernels (but that should be the case here)

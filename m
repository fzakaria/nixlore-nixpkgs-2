From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some pitfalls from the Raspberry Pi 4 specific sd image
Date: Thu, 11 Jun 2020 04:14:41 +0000
Message-ID: <90119.c642395216@nixpkgs.nixlore.dev>
In-Reply-To: <90119@nixpkgs.nixlore.dev>
References: <90119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90119#issuecomment-642395216
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, completely forgot that that PR existed even.

Though yeah, this is a more "proper" fix, in my opinion, as we are properly making the distinction between the "FIRMWARE" partition for mainline-based devices, and this "this is actually the boot partition" setup.

From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: build PVH variant of Grub2 for Xen
Date: Mon, 03 May 2021 19:27:27 +0000
Message-ID: <121514.c831480049@nixpkgs.nixlore.dev>
In-Reply-To: <121514@nixpkgs.nixlore.dev>
References: <121514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121514#issuecomment-831480049
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the `xen` build already exhibits the same issue, I guess we can ignore the issue and leave it for fixing later. It's been this way for a while. It's not causing much harm. A failed build on Hydra (:x:), but fails quickly.

I guess this would require more in-depth knowledge of the GRUB platform details in the derivation, and setting `meta.platforms` according to the grub flavour being built / features being enabled.

From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.0 -> 4.3
Date: Sun, 18 Sep 2022 15:58:34 +0000
Message-ID: <191747.c1250336902@nixpkgs.nixlore.dev>
In-Reply-To: <191747@nixpkgs.nixlore.dev>
References: <191747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191747#issuecomment-1250336902
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

socat is not documented but [used in the script](https://github.com/quickemu-project/quickemu/blob/d1d7920f0a7a7cf1670f9879e0b49dd877cf7060/quickemu#L1403). I opened [an upstream issue](https://github.com/quickemu-project/quickemu/issues/556). The patch failed to apply so I use sed instead and hope it's more robust. Maybe we should upstream the patch.

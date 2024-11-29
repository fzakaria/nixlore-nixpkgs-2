From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Fri, 29 Nov 2024 15:26:24 +0000
Message-ID: <153343.c2508031229@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-2508031229
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aviallon Isn't Nix already resetting all timestamps to zero? Not sure if this applies to gcc build as re-invoking nix-build later doesn't rebuild the kernel (as __DATE___ and __TIME__ macros changed). Could you share more info on what you mean?

(setting `export SOURCE_DATE_EPOCH=0` didn't change anything)

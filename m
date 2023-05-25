From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop.tg_owt: unpin openssl_1_1
Date: Thu, 25 May 2023 15:15:02 +0000
Message-ID: <229392.c1563085762@nixpkgs.nixlore.dev>
In-Reply-To: <229392@nixpkgs.nixlore.dev>
References: <229392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229392#issuecomment-1563085762
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't apply to kotatogram as there were no releases in a year and you can't use newer webrtc with older software as it has no API stability guarantees.

I replace `openssl_1_1` -> `openssl` in `tg_owt.nix` on current master nixpkgs,  
it seems fine for voice chat (tested with my contacts, not groups).

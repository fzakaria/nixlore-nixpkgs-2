From: "robbert-vdh" <robbert-vdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Sun, 14 Feb 2021 19:38:37 +0000
Message-ID: <108835.c778829602@nixpkgs.nixlore.dev>
In-Reply-To: <108835@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#issuecomment-778829602
X-GitHub-Login: robbert-vdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something that may also be good to be aware of is that yabridge (or any application compiled with wineg++ that directly or indirectly uses `shobjidl.h`) will not compile with Wine 6.2, or specifically with any Wine version after https://github.com/wine-mirror/wine/commit/0c19e2e487d36a89531daf4897c0b6390d82a843. I've reported the bug to Wine's bug tracker [here](https://bugs.winehq.org/show_bug.cgi?id=50670).

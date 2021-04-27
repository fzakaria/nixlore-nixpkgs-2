From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protontricks: 1.4.4 -> 1.5.0
Date: Tue, 27 Apr 2021 13:50:06 +0000
Message-ID: <120612.c827622122@nixpkgs.nixlore.dev>
In-Reply-To: <120612@nixpkgs.nixlore.dev>
References: <120612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120612#issuecomment-827622122
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Hmm, the only changes that are unnecessary are the unused legacy runtime functions that I removed (their purpose is replaced by the fhs environment setup by `steam-run`). Although, I removed those functions in the previous patch, so keeping them in would make the diff bigger.

The diff probably looks so big because upstream changed so much in 1.5.0. Maybe it would be easier to just look through just the patch file instead of the diff between the old and new patch file?

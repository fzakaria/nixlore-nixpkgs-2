From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywick: mark broken due to missing dependencies
Date: Thu, 17 Nov 2022 23:19:18 +0000
Message-ID: <201694.c1319336248@nixpkgs.nixlore.dev>
In-Reply-To: <201694@nixpkgs.nixlore.dev>
References: <201694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201694#issuecomment-1319336248
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the stale PR first attempting to add it (#165715), `albumentations` has added even more dependencies, including on `python3Packages.imgaug` which is broken due to not having been updated to a recent `skimage` , so it likely isn't possible right now.

~I have a PR to add prodict in #189748 but it was never reviewed.~

From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.11.52-beta6 -> 3.12.0-beta9
Date: Tue, 06 Jun 2023 20:54:27 +0000
Message-ID: <230931.c1579435185@nixpkgs.nixlore.dev>
In-Reply-To: <230931@nixpkgs.nixlore.dev>
References: <230931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230931#issuecomment-1579435185
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, looks like the issue was resolved ['somewhere between `3.12.0-beta2` and `3.12.0-beta5`](https://matrix.to/#/!SmpYnfgraWVJABqUoy:matrix.org/$lI6JK3V1qd7-wg-t7VUXJZoDVBWnFN7nEcvPr-w3SqU?via=nixos.org&via=matrix.org&via=beeper.com) so this should be good to go. We are looking to [pin 3.12.0-beta8](https://github.com/Jovian-Experiments/Jovian-NixOS/pull/83) in Jovian-NixOS given the recent kernel-gamescope "pairing" in the vendor OS to avoid breakages.

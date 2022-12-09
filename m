From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix build
Date: Fri, 09 Dec 2022 14:25:54 +0000
Message-ID: <205193.c1344372713@nixpkgs.nixlore.dev>
In-Reply-To: <205193@nixpkgs.nixlore.dev>
References: <205193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205193#issuecomment-1344372713
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream already seems to be relaxing this check as of v252, so I think we can drop the patch: [systemd/systemd@c0aa23c](https://github.com/systemd/systemd/commit/c0aa23cf1ed4b3cbbcaf8b19d47e6e29dc28c9a0). It connects to my Ledger device just fine without it.

Thanks for confirming! So looks like we can drop the patch all together. Do you want to update the PR with that and merge, or should I get to it later?

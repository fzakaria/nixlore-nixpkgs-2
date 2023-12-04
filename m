From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter: Broken, Schema not found
Date: Mon, 04 Dec 2023 13:04:21 +0000
Message-ID: <255923.c1838597670@nixpkgs.nixlore.dev>
In-Reply-To: <255923@nixpkgs.nixlore.dev>
References: <255923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255923#issuecomment-1838597670
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ([at] natsukium) Could you please create a PR for the fix commit to nixos-23.11? The commit is missing from the backports that went from release-23.11 -> nixos-23.11, which makes jupyter broken in the nixos branch.

The PR is labelled property so the bot kicks in and the [PR](https://github.com/NixOS/nixpkgs/pull/269087) is merged.

Right now hydra may be building the next round of stuff to bump the branch 

You can track the progress here: https://nixpk.gs/pr-tracker.html?pr=269087

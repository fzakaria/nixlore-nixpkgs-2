From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywlroots: revert to pywlroots 0.15.24
Date: Sat, 18 Mar 2023 18:50:19 +0000
Message-ID: <221793.r1347123532@nixpkgs.nixlore.dev>
In-Reply-To: <221793@nixpkgs.nixlore.dev>
References: <221793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221793#pullrequestreview-1347123532
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 221793` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python311Packages.qtile-extras

  4 packages built:

- python310Packages.pywlroots
- python310Packages.qtile-extras
- python311Packages.pywlroots
- qtile

That `python311Packages.qtile-extras` build was already failing before `qtile` was broken in the last staging-next (and `python310Packages.qtile-extras` builds fine again like before). So this looks good to me!

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>

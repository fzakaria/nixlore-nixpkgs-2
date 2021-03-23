From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: fix Qt wrapping
Date: Tue, 23 Mar 2021 10:47:27 +0000
Message-ID: <117333.r618443757@nixpkgs.nixlore.dev>
In-Reply-To: <117333@nixpkgs.nixlore.dev>
References: <117333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117333#pullrequestreview-618443757
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks :) It can be tightened in two places:

1. It seems like `dontWrapQtApps` can be removed completely, and the `postFixup` phase removed
2. In `all-packages.nix`, it should say `libsForQt5` instead of `libsForQt514` I think.

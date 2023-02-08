From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Wed, 08 Feb 2023 19:06:52 +0000
Message-ID: <213896.c1423104844@nixpkgs.nixlore.dev>
In-Reply-To: <213896@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#issuecomment-1423104844
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an example of a maintained package where the maintainer wants to maintain a version newer than in stackage.

For this reason, I vote to replace the [override in configuration-common.nix](https://github.com/NixOS/nixpkgs/pull/213896/files#diff-06cdf278a2cf7f0e7793a4a8d19cbdd6e6a3a3722482708833ef9270b65d7d56R2337-R2338) with a _commented_ entry in [the stackage-update script.](https://github.com/NixOS/nixpkgs/blob/09d38c4d143ee3c338ce988a8bf1ff5e996809e8/maintainers/scripts/haskell/update-stackage.sh#L54)

That way, we don’t need to bump the override every time when Agda receives an update. I also vote that we should do this for other similar cases.

@NixOS/haskell do you agree?

Edit: I was a bit too quick here, @iblech is not currently marked as an Agda maintainer. @turion, though, is and seems to agree with this PR.

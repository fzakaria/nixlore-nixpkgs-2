From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Fri, 07 Oct 2022 10:44:43 +0000
Message-ID: <194310.c1271428645@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1271428645
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update script is still failing when run from outside the root, but other than that, everything seems to be working and I think it's a `+1` from me.

Give it a try now! I forgot to set the working directory of the `update-source-version` command which also expects to be run from repo root (this was the only change in that last force-push -- also I tested that it works outside of root in a more robust way so I'm fairly confident it works now)

Thank you again for catching all of the little mistakes and unportable bits with that update script, it does help to make it robust to however it is run (like by r-ryantm, `maintainers/scripts/update.nix`, manually in package directory, etc.)

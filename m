From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ImageMagick: Enable Pango when enabling librsvg
Date: Mon, 26 Sep 2022 21:39:35 +0000
Message-ID: <192344.c1258663905@nixpkgs.nixlore.dev>
In-Reply-To: <192344@nixpkgs.nixlore.dev>
References: <192344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192344#issuecomment-1258663905
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you just remove the last commit instead of reverting it? E.g. by using `git rebase -i HEAD^^^`.

We don't want unnecessary commits in the history on master.

From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly-archive: unbreak
Date: Tue, 02 May 2023 10:02:54 +0000
Message-ID: <229443.c1531205916@nixpkgs.nixlore.dev>
In-Reply-To: <229443@nixpkgs.nixlore.dev>
References: <229443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229443#issuecomment-1531205916
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

Sorry for the problems with the regenerate script. I am kind-of iterating on that one at the moment.

Can you add a comment that streamly-archive only works with streamly >= 0.9.0. The perfect solution would actually be an assert on the version of `self.streamly.version < 0.9.0` so we know to remove this override.

Also, you might want to add yourself as maintainer of streamly-archive so that the package won’t break silently in the future.

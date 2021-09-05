From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imake: do not skip Linux* vendor definitions
Date: Sun, 05 Sep 2021 21:42:47 +0000
Message-ID: <135414.c913232344@nixpkgs.nixlore.dev>
In-Reply-To: <135414@nixpkgs.nixlore.dev>
References: <135414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135414#issuecomment-913232344
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice detective work :)

The transfig failure is happening in staging-next too, as well as similar errors in mlvwm, nas, and vncrec. If I rebase your commits onto staging-next it appears to fix all of them, so can this target staging-next?

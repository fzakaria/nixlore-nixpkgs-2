From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Update Haskell package set to LTS 16.1 (plus other fixes)
Date: Fri, 12 Jun 2020 20:49:00 +0000
Message-ID: <90032.c643477351@nixpkgs.nixlore.dev>
In-Reply-To: <90032@nixpkgs.nixlore.dev>
References: <90032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90032#issuecomment-643477351
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't merge today, unfortunately, because there are too many build errors left to fix. `cabal-install` and `stack` seem to be broken and Hydra is in no shape to help us figure out why these builds fail since it has a backlog of 100,000 builds in the queue already. I'll either merge this PR off-stream in the next couple of days or we'll try again next Friday, depending on how complicated the missing fixes are.

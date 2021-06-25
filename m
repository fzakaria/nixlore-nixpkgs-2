From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6 -> 1.6.1
Date: Fri, 25 Jun 2021 11:52:50 +0000
Message-ID: <128036.c868444939@nixpkgs.nixlore.dev>
In-Reply-To: <128036@nixpkgs.nixlore.dev>
References: <128036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128036#issuecomment-868444939
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. Backporting the Sway update makes sense for the bug fixes but the wlroots update could cause regressions. I guess if someone on NixOS 21.05 can test it (extensively / for a few days) it should be ok to backport (there might/will still be some regressions, like in the VM test, but it should hopefully be acceptable then). I do agree with @Synthetica9 that we should backport it as `wlroots_0_14` (to avoid accidentally breaking other packages).

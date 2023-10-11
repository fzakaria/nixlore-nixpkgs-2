From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: add deCONZ Zigbee gateway support
Date: Wed, 11 Oct 2023 11:53:58 +0000
Message-ID: <255726.c1757529771@nixpkgs.nixlore.dev>
In-Reply-To: <255726@nixpkgs.nixlore.dev>
References: <255726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255726#issuecomment-1757529771
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not refactoring though (https://en.wikipedia.org/wiki/Code_refactoring), since the patches introduce externally visible changes. (Actually, that's the only thing they do, so the changes are in fact of a non-refactoring character.)

I guess we could group 3 out of 4 deconz commits under `deconz: improve meta attributes` (+ bullet list body). But why? Is it to minimize the number of commits in a PR? That would take a 6 commit PR down to 4 commits. But we could make even bigger reductions by collapsing them all into the PR title `nixos: add deCONZ Zigbee gateway support`. ('m not suggesting that we do that.)

I think I prefer small and to-the-point commits. But if you have strong feelings about it, I can squash 3 deconz commits into 1?

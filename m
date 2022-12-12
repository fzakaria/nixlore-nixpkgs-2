From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt514.qt5.qtwebengine: fix build on GCC with a kludge
Date: Mon, 12 Dec 2022 06:38:45 +0000
Message-ID: <203299.c1345971223@nixpkgs.nixlore.dev>
In-Reply-To: <203299@nixpkgs.nixlore.dev>
References: <203299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203299#issuecomment-1345971223
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`libsForQt514.qt5.qtwebengine` seems to build fine now, even without this PR. I can't find the change that fixed it, but unless it's still broken somewhere, I propose we close this.~~

Actually, looks like it doesn't in 22.11, and `libsForQt514` have been removed in master.

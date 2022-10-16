From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-irc: Compile typescript
Date: Sun, 16 Oct 2022 09:39:18 +0000
Message-ID: <196253.c1279932920@nixpkgs.nixlore.dev>
In-Reply-To: <196253@nixpkgs.nixlore.dev>
References: <196253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196253#issuecomment-1279932920
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, and confirmed this fixes the test, which was failing until now. ~~Consider adding it to `passthru.tests` to reduce the chance of future breakage?~~

**Edit**: misread the ofborg action, it just isn't there on darwin since it doesn't work there. Looks good to merge.

From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime-lite : add missing library and refactor
Date: Sat, 11 Feb 2023 16:39:31 +0000
Message-ID: <197742.c1426818452@nixpkgs.nixlore.dev>
In-Reply-To: <197742@nixpkgs.nixlore.dev>
References: <197742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197742#issuecomment-1426818452
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems obvious to me that the refactored code is cleaner and better written. I personally don't see a need for added rationale: it's much more obvious what it actually does if you glance at the diffs.

At the time when the PR was submitted, it fixed a broken package, so it was unlikely to break any working code. It's not the author's fault the PR wasn't touched for so long that a different PR fixed the same bug.

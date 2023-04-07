From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbcl: cleanup old versions
Date: Fri, 07 Apr 2023 15:23:48 +0000
Message-ID: <209024.c1500386339@nixpkgs.nixlore.dev>
In-Reply-To: <209024@nixpkgs.nixlore.dev>
References: <209024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209024#issuecomment-1500386339
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think _now_ StumpWM uses fresh SBCL. On the bright side, this is a side effect of a large refactoring (coming together with an update). On the dark side, it created a few merge conflicts.

But now I think that indeed dropping almost all the old version is fine. Could you please rebase (or redo, given this is mainly deletions) this?

On another note, do you want to be in the Lisp team (another part of the refactors…)? Or maybe added just to the list of SBCL maintainers?

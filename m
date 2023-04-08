From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Sat, 08 Apr 2023 19:19:03 +0000
Message-ID: <225220.c1500959908@nixpkgs.nixlore.dev>
In-Reply-To: <225220@nixpkgs.nixlore.dev>
References: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220#issuecomment-1500959908
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, to state the obvious it's a full linux rebuild:

Yes indeed.

~~The low-rebuilds version in https://github.com/NixOS/nixpkgs/pull/225273 has been updated; I'm just waiting to make sure it works before undraftifying it.  If it works, I think the best plan is to merge that one to `staging-next`, and then in the next full-rebuild cycle revert #225273 and merge this.~~ Edit: @vcunat [intends](https://github.com/NixOS/nixpkgs/pull/225273#issuecomment-1500961697) to put this into the next full-rebuild cycle, so the low-rebuilds version is not needed.

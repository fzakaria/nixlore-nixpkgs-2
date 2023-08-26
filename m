From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "qutebrowser: 2.5.4 -> 3.0.0""
Date: Sat, 26 Aug 2023 20:56:06 +0000
Message-ID: <251668.c1694500087@nixpkgs.nixlore.dev>
In-Reply-To: <251668@nixpkgs.nixlore.dev>
References: <251668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251668#issuecomment-1694500087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A downgrade would lead to data loss.
> 
> I don't understand what you mean by this.

Qt5's webengine can't deal with the SQLite database after migrations were applied

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wire desktop bump
Date: Thu, 03 Nov 2022 13:21:01 +0000
Message-ID: <196593.c1302107889@nixpkgs.nixlore.dev>
In-Reply-To: <196593@nixpkgs.nixlore.dev>
References: <196593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196593#issuecomment-1302107889
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to strace, but ended up with hundreds of megabytes of straces, that `strace-analyzer` wasn't able to read. There's also some processes segfaulting in a `strlen` function (?), but while concerning, it looks like these were also happening with the previous version, which still starts up, so probably unrelated.

@SuperSandro2000 can you log in with the new version? Otherwise I'd probably send a revert PR.

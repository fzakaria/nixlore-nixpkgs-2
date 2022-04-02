From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] perlPackages.CompressRawZlib: doCheck = false; for now
Date: Sat, 02 Apr 2022 13:23:40 +0000
Message-ID: <166910.c1086640636@nixpkgs.nixlore.dev>
In-Reply-To: <166910@nixpkgs.nixlore.dev>
References: <166910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166910#issuecomment-1086640636
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we try applying https://github.com/madler/zlib/commit/ec3df00224d4b396e2ac6586ab5d25f673caa4c2 to zlib as seems to be recommended in https://github.com/madler/zlib/issues/613 to work around a `jar` bug (which sounds very relevant)? Maybe even the tests here would pass then…

Tried yesterday, didn't fix this problem. Doesn't mean we shouldn't pick up a regression fix.

From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.21.3 -> 1.22.0
Date: Fri, 13 Aug 2021 17:21:27 +0000
Message-ID: <132759.c898609649@nixpkgs.nixlore.dev>
In-Reply-To: <132759@nixpkgs.nixlore.dev>
References: <132759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132759#issuecomment-898609649
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR for the fix is up.

Funnily enough, all the errors I mentioned in "Problem 2" above were red-herrings.  It turns out they're benign and were present before the upgrade to 1.22 too.  I don't see those errors in my live cluster though, so I'll have a look later to figure out why the tests are showing them.

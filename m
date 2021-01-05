From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] postgresql: 9.5.23 -> 9.5.24, 9.6.19 -> 9.6.20, 10.14 -> 10.15, 11.9 -> 11.10, 12.4 -> 12.5
Date: Tue, 05 Jan 2021 20:02:19 +0000
Message-ID: <108495.c754866499@nixpkgs.nixlore.dev>
In-Reply-To: <108495@nixpkgs.nixlore.dev>
References: <108495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108495#issuecomment-754866499
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch `stabilize-timetz-dst.patch` fixed tests that didn't work in the current DST season. So if the build passes, which is the case, that can only be because the test patch was included in these releases.

I'll mark this a draft to avoid notification spam because of the rebase. Please mark as ready for review when done.

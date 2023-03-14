From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Tue, 14 Mar 2023 22:35:29 +0000
Message-ID: <210423.r1340383471@nixpkgs.nixlore.dev>
In-Reply-To: <210423@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#pullrequestreview-1340383471
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've read and ponder for a long time now.
Some thoughts about making the error scenario about unequal roots handle-able, but these functions _are_ the right tool for the job, because most of the time, equality of roots is an ambient property that can be assumed and forgotten by the caller exactly because it's checked here.
We might want to help with detecting unequal roots ahead of time for functions that need to care about that for whatever reason, but I don't think we have an example of that yet, and it doesn't have to be in scope for this pr.

Reviewed-by: roberth <roberth@users.noreply.github.com>

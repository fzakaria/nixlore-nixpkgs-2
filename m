From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: import sphinx and sympy update patches, update pari 2.13 patch
Date: Fri, 02 Jul 2021 00:10:37 +0000
Message-ID: <128831.c872623898@nixpkgs.nixlore.dev>
In-Reply-To: <128831@nixpkgs.nixlore.dev>
References: <128831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128831#issuecomment-872623898
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging! 

I try to always link to the corresponding trac issue and ensure that `fetchSageDiff` is always called with a commit from that issue (sometimes I forget and timokau keeps me honest :)). But if you pick the wrong base for the diff, then you might be pulling in a whole Sage upgrade as well. I wonder if we could have a basic check to ensure the diff does not include a version string change, at least.

By the way, I don't remember having this problem of not being able to just pick the last commit from the ticket before. More precisely, I don't remember mid-ticket rebases messing up the final diffs. Maybe something changed upstream and patches are no longer being rebased before getting pushed to the `develop` branch?

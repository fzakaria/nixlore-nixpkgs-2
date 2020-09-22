From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09: allow hardware.u2f to be superfluously set, to ease staged migrations
Date: Tue, 22 Sep 2020 10:50:12 +0000
Message-ID: <98456.c696645902@nixpkgs.nixlore.dev>
In-Reply-To: <98456@nixpkgs.nixlore.dev>
References: <98456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98456#issuecomment-696645902
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have a way to remember to change options that defined with mkSuperfluousOptionModule to use mkRemovedOptionModule instead?

I suppose this isn't different to how we remember to clean up old occurrences mkRemovedOptionModule. This issue is just proposing having an extra step.

Option is used
=> Option is marked as deprecated (mkSuperfluousOptionModule)
=> Option is marked as removed. (mkRemovedOptionModule)
=> Option is removed from VCS.

I'll write a PR.

From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] mutt: apply patch for CVE-2020-28896
Date: Sun, 22 Nov 2020 12:12:35 +0000
Message-ID: <104583.c731738420@nixpkgs.nixlore.dev>
In-Reply-To: <104583@nixpkgs.nixlore.dev>
References: <104583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104583#issuecomment-731738420
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I apparently missed this, but [4586b2f](https://github.com/NixOS/nixpkgs/commit/4586b2f0d0cce2916766dfcd1b717c0940d865ef) is not pointing to any commit in nixpkgs, so the reference isn't very helpful.
> If [23db21e](https://github.com/NixOS/nixpkgs/commit/23db21e3138f02f5318ef7539bbf164868199351) was originally only commited to release-20.09, then it the backport to release-20.03 IMO should originate from there.

If this PR (which contains 4586b2f0d0cce2916766dfcd1b717c0940d865ef) is merged into nixpkgs, then the reference from 23db21e3138f02f5318ef7539bbf164868199351 to 4586b2f0d0cce2916766dfcd1b717c0940d865ef would resolve?

I agree that it would probably be best to port from 20.09 to 20.03, and not from 20.03 to 20.09. Sorry about that.

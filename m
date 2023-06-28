From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: add retry
Date: Wed, 28 Jun 2023 15:19:26 +0000
Message-ID: <238452.c1611637396@nixpkgs.nixlore.dev>
In-Reply-To: <238452@nixpkgs.nixlore.dev>
References: <238452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238452#issuecomment-1611637396
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for this!
> 
> I was cooking up a PR to change ureq out for minreq or isahc too, because it seemed the flakiness was mostly due to internal problems with ureq (and even with network trouble minreq did just fine where ureq didn't), but this is probably a good idea to have anyway
> 
> Could you also make the hosted git URL tarball download use the same retry logic?

I have changed it for that.

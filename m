From: "teor2345" <teor2345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zcash: 5.3.0 -> 5.4.2
Date: Thu, 16 Feb 2023 23:30:16 +0000
Message-ID: <216422.c1433879898@nixpkgs.nixlore.dev>
In-Reply-To: <216422@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422#issuecomment-1433879898
X-GitHub-Login: teor2345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's true that zcash may build without including the latest changes to tl-expected. However, in the spirit of correctness I think we should wait until @daira's changes (which were approved and merged) are available in nixpkgs.
> 
> I got the ball rolling with #216551. Hopefully it can be merged soon.

This patch is already applied as part of the zcash build, so there's no need to wait:
https://github.com/zcash/zcash/pull/6138/files

Also, the current zcashd version in nixpkgs has reached its expiry halt and no longer runs.

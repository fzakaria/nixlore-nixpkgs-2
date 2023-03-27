From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Mon, 27 Mar 2023 19:10:45 +0000
Message-ID: <206763.c1485724671@nixpkgs.nixlore.dev>
In-Reply-To: <206763@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#issuecomment-1485724671
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good to me now. We probably also need to target staging here (and for all other texlive changes) or wait until #222471 hits stable, right?

If the po4a changes reduces the number of rebuilds substantially, I'd rather wait. Staging fails more often than master and makes it harder to trust we are not slipping in typos.

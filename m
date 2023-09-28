From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3 "Found duplicated packages in closure"
Date: Thu, 28 Sep 2023 00:33:25 +0000
Message-ID: <255810.c1738281732@nixpkgs.nixlore.dev>
In-Reply-To: <255810@nixpkgs.nixlore.dev>
References: <255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255810#issuecomment-1738281732
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to remove `sphinx` from `sphinx-rtd-theme`, but it is not so easily done.  `sphinx-rtd-theme` uses the sphinx logging facilities, locale, and it has a number of places where HTML generation is dependent on sphinx version.  Not impossible to remove, but it would likely break locale functionality.

Additionally `sphinx-rtd-theme` uses `sphinxcontrib-jquery` which uses `sphinx` and has similar difficult-to-remove dependencies.

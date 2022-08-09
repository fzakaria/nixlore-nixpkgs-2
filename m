From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-daemon: make checkConfig fully disable nix.conf validation
Date: Tue, 09 Aug 2022 23:39:09 +0000
Message-ID: <161124.r1067496718@nixpkgs.nixlore.dev>
In-Reply-To: <161124@nixpkgs.nixlore.dev>
References: <161124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161124#pullrequestreview-1067496718
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I still think having `checkConfig` as an enum to specify the filtering level is more flexible, but I doubt we will reach sufficient complexity in validation to require it(one can argue validation should be done in another tool when this occurs). Given there are only three states, your approach of using another variable is simpler.

Reviewed-by: polykernel <polykernel@users.noreply.github.com>

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] haskellPackages: update stackage and hackage
Date: Thu, 04 Nov 2021 01:06:29 +0000
Message-ID: <142641.c960351912@nixpkgs.nixlore.dev>
In-Reply-To: <142641@nixpkgs.nixlore.dev>
References: <142641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-960351912
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of stuff has fixed itself either via restart or a regression being adressed in master. The remaining failures have either been introduced in master (nokogiri on darwin) or are beyond our power for now (GHC 9.2.1 on aarch64-linux).

For GHC 9.2.1, we could work around the issue, but I'm not sure if disabling test suites that fail because of a buggy `hGetContents` is a good idea…

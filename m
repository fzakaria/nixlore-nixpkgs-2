From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] haskellPackages.webify: unbreak, jailbreak, as patches are not upstreamable atm
Date: Tue, 01 Jun 2021 10:59:48 +0000
Message-ID: <125191.c852032374@nixpkgs.nixlore.dev>
In-Reply-To: <125191@nixpkgs.nixlore.dev>
References: <125191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125191#issuecomment-852032374
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made this change a backport of the version of your commit I cherry-picked onto `haskell-updates` (for unstable), so the commit format is more in line with our [policy for backports](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes). Since this change is also useful for unstable, it'd be confusing if it was in both channels without the 21.05 being a backport.

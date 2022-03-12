From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDunePackage: Use dune 2 by default
Date: Sat, 12 Mar 2022 21:45:02 +0000
Message-ID: <163766.r908060075@nixpkgs.nixlore.dev>
In-Reply-To: <163766@nixpkgs.nixlore.dev>
References: <163766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163766#pullrequestreview-908060075
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the `useDune2` option should stay, just default to `true` instead of `false`. This means that all derivations that set it explicitly will continue working and only ones that *require* dune 1 need adjustment.

Also don't forget to add a changelog entry.

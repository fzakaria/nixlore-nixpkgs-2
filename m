From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.glean-parser: 6.4.0 -> 7.0.0
Date: Wed, 01 Feb 2023 12:19:53 +0000
Message-ID: <212894.c1411970049@nixpkgs.nixlore.dev>
In-Reply-To: <212894@nixpkgs.nixlore.dev>
References: <212894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212894#issuecomment-1411970049
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires an upgrade to `python3Packages.glean-sdk`, open at #213959. Both these PRs will fail to build unless the other is merged.

`nixpkgs-review` result when running on a branch with both commits:

  6 packages built:

- mozillavpn
- mozphab
- python310Packages.glean-parser
- python310Packages.glean-sdk
- python311Packages.glean-parser
- python311Packages.glean-sdk

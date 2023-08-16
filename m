From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Wed, 16 Aug 2023 22:21:28 +0000
Message-ID: <247475.c1681342924@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1681342924
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we moved to fast here, if anything we moved slower than usual. https://github.com/NixOS/nixpkgs/pull/188777, https://github.com/NixOS/nixpkgs/pull/204841, https://github.com/NixOS/nixpkgs/pull/211290

We can always revert and try again if necessary. https://github.com/NixOS/nixpkgs/pull/212010, https://github.com/NixOS/nixpkgs/pull/212769

2.17.0 was cut three weeks ago and added to nixpkgs the following day. This PR was opened two weeks after that and merged a week later.

I think waiting half of the six week nix tag cycle to bump the default in nixpkgs is sufficient, if it isn't then perhaps people should be testing against master of the nix repo and not waiting for a new tag.

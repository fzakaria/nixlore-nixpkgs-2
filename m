From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Mon, 15 Jan 2024 21:23:47 +0000
Message-ID: <255086.r1822266198@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#pullrequestreview-1822266198
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR currently adds 4 non-trivial, untested and undocumented `lib` functions. Either those should be done in smaller PRs (see also the new [lib PR guidelines](https://github.com/NixOS/nixpkgs/tree/master/lib#pr-guidelines)), or we shouldn't expose them publicly, as [hinted](https://github.com/NixOS/nixpkgs/pull/255086#issuecomment-1731146174) by Robert.

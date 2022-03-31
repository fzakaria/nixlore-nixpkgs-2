From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] haskellPackages: update stackage and hackage
Date: Thu, 31 Mar 2022 17:33:52 +0000
Message-ID: <166460.c1084908170@nixpkgs.nixlore.dev>
In-Reply-To: <166460@nixpkgs.nixlore.dev>
References: <166460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166460#issuecomment-1084908170
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe #166571 and #166548 could be merged simultaneously to save a bit on mass-rebuilds.

Yeah, I was thinking that, too, maybe we'll even be able to combine this with the upcoming `zlib`-related `stdenv` rebuild, so we'd get 3 changes done in one rebuild.

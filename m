From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] haskellPackages: update stackage and hackage
Date: Wed, 03 May 2023 11:40:40 +0000
Message-ID: <228965.c1532879380@nixpkgs.nixlore.dev>
In-Reply-To: <228965@nixpkgs.nixlore.dev>
References: <228965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228965#issuecomment-1532879380
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builder tries to build fresh release of comfort-glpk-0.0.1 from Hackage, but it cannot find utility-ht-0.0.17. However, it is already released on Hackage: https://hackage.haskell.org/package/utility-ht-0.0.17

There is a utility-ht_0_0_17 attribute. So we need to override the input of comfort-glpk to use that one.

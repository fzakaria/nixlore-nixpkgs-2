From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] haskellPackages: update stackage and hackage
Date: Tue, 02 May 2023 23:38:42 +0000
Message-ID: <228965.c1532282668@nixpkgs.nixlore.dev>
In-Reply-To: <228965@nixpkgs.nixlore.dev>
References: <228965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228965#issuecomment-1532282668
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Tue, 2 May 2023, maralorn wrote:

>     Maintained Linux packages with build failure
>
>  *  [📱❌] [🐧❌] haskellPackages.comfort-glpk @thielema

Builder tries to build fresh release of comfort-glpk-0.0.1 from Hackage, 
but it cannot find utility-ht-0.0.17. However, it is already released on 
Hackage:
    https://hackage.haskell.org/package/utility-ht-0.0.17

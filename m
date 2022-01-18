From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] haskellPackages: update stackage and hackage
Date: Tue, 18 Jan 2022 09:35:33 +0000
Message-ID: <154461.c1015229837@nixpkgs.nixlore.dev>
In-Reply-To: <154461@nixpkgs.nixlore.dev>
References: <154461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154461#issuecomment-1015229837
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @domenkozar Seems like the `cachix` update has broken the hercules-ci packages.

Thanks, that is entirely my mistake. I wish Haskell had tooling to catch breaking changes for modules.

I've pushed a patch that fixes the build!

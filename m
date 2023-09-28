From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Thu, 28 Sep 2023 12:51:32 +0000
Message-ID: <235226.c1739103487@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#issuecomment-1739103487
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

things done

https://github.com/NixOS/nixpkgs/compare/97135d6fa36159f04c37529ab90820a4462d37f1..7425a11b43a3f3ce8e7880f61d1ec42063230267
- use `config.cudaSupport` without `or false`
- remove `symlinkJoin`
- add a comment for using `llvmPackages_12`
- drop `autoPatchelfHook`

https://github.com/NixOS/nixpkgs/compare/7425a11b43a3f3ce8e7880f61d1ec42063230267..0b93e56237687efe526ab2a595356debee9da50c
- update 1.2.1 -> 1.2.2

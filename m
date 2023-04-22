From: "TristanCacqueray" <TristanCacqueray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.text-time: remove broken attribute
Date: Sat, 22 Apr 2023 14:40:52 +0000
Message-ID: <227620.c1518675606@nixpkgs.nixlore.dev>
In-Reply-To: <227620@nixpkgs.nixlore.dev>
References: <227620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227620#issuecomment-1518675606
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the latest version also works with ghc92, e.g. this worked: `(import ./. {}).haskell.packages.ghc92.ghcWithPackages (p: [ p.text-time ])`

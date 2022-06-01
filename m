From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgweb: 0.11.7 -> 0.11.11
Date: Wed, 01 Jun 2022 19:37:47 +0000
Message-ID: <175215.c1144056151@nixpkgs.nixlore.dev>
In-Reply-To: <175215@nixpkgs.nixlore.dev>
References: <175215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175215#issuecomment-1144056151
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my macOS 12 with nix-darwin I had to change `sha256-Svy0aZKOGL0vrT058szlpS5t7NvzcyRCHRksdmdkckI=` to `sha256-wCNa87fpFQx7z03IBZ/LBdX2jbSSlHxDb0iOXxDytWI=`.

I am unsure what the implication of this is, whether this is expected or it means this PR will not work with nix-darwin?

After this change, pgweb built fine and I could run it.

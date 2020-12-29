From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] haskellPackages.servant: stop building documentation
Date: Tue, 29 Dec 2020 14:16:00 +0000
Message-ID: <107858.c752091212@nixpkgs.nixlore.dev>
In-Reply-To: <107858@nixpkgs.nixlore.dev>
References: <107858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107858#issuecomment-752091212
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find a bit sad to remove it. Can't we hardcode the doc version and assert that the hardocded version matches super.servant.version ? The doc could be made optional so that it doesn't break the build. Putting it in another derivation can be confusing: harder to find and is that a servant package or just the servant doc ?

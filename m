From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Tue, 25 Jan 2022 17:42:57 +0000
Message-ID: <146770.c1021446732@nixpkgs.nixlore.dev>
In-Reply-To: <146770@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#issuecomment-1021446732
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overriding was already possible before this PR with the slightly different

Ah, very annoying, this did not occur to me at all, sorry! I'll amend the documentation and changelog as well. I *also* think we can add a thing that causes the old scheme to generate a nicer error message.

Not sure if I had done the same had I known this, but with the deed being done I do think it's an improvement, since it's overall a bit clearer and more consistent with the rest of nixpkgs and allows for overriding `withPackages` globally which wasn't possible before.

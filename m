From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-documentation: discuss hydra builds
Date: Tue, 12 Oct 2021 02:17:10 +0000
Message-ID: <141229.c940596421@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229#issuecomment-940596421
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo, good, I wanted to open the discussion. Yes, fixing all the packages does seem overkill, there are a lot of obscure packages. I like the idea of defining a core set of packages, defined by the packages used by `generate-r-packages.R` and other nix tools. Would all other packages be fixed on demand, when a user actually needs the package?

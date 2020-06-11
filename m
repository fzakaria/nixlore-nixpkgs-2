From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasql-notifications: unbreak
Date: Thu, 11 Jun 2020 00:39:56 +0000
Message-ID: <90062.c642338455@nixpkgs.nixlore.dev>
In-Reply-To: <90062@nixpkgs.nixlore.dev>
References: <90062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90062#issuecomment-642338455
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steve-chavez Could you rebase this on the `haskell-updates` branch (instead of `master`), and change the base branch here on github as well?

Oh, and `haskell-updates` recently switched from LTS-15 to LTS-16, so you might want to do a quick check that these packages you're interested in still compile.

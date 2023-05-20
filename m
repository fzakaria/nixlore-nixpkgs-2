From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gauge: fix darwin build
Date: Sat, 20 May 2023 16:11:38 +0000
Message-ID: <232950.r1435421492@nixpkgs.nixlore.dev>
In-Reply-To: <232950@nixpkgs.nixlore.dev>
References: <232950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232950#pullrequestreview-1435421492
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't apply patches conditionally based on the platform when possible. Platform conditionals should be handled in the code (I assume this is the case). Always applying the patch makes it easier to catch regressions.

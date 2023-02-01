From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune_3: enable for OCaml < 4.08
Date: Wed, 01 Feb 2023 14:52:20 +0000
Message-ID: <213932.r1279270838@nixpkgs.nixlore.dev>
In-Reply-To: <213932@nixpkgs.nixlore.dev>
References: <213932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213932#pullrequestreview-1279270838
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the goal with duneVersion: move all packages to duneVersion = 3 ? I think we could detect all those package with a check at build time in dune_2.

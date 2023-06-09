From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update aliases.nix with node 20 aliases
Date: Fri, 09 Jun 2023 11:24:34 +0000
Message-ID: <236796.c1584421910@nixpkgs.nixlore.dev>
In-Reply-To: <236796@nixpkgs.nixlore.dev>
References: <236796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236796#issuecomment-1584421910
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply because `nodejs-18_x` appears before `nodejs_18`. There was a treewide change that deprecated all `nodejs-*_x` in favour of `nodejs_*` in November 2022, the aliases will presumably be removed a year later.

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak postgrest dependencies
Date: Tue, 12 Jul 2022 22:06:24 +0000
Message-ID: <181110.c1182543165@nixpkgs.nixlore.dev>
In-Reply-To: <181110@nixpkgs.nixlore.dev>
References: <181110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181110#issuecomment-1182543165
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked your commits onto `haskell-updates` with minor fixups:

0d1e99decbf haskellPackages.hspec-wai-json: unbreak

4cd2df0a47f haskellPackages.hasql-dynamic-statements: skip db dependent tests
85dfc90f5ab haskellPackages: collect hasql test overrides in one place

`postgrest` doesn't build yet, leaving that for a future PR.

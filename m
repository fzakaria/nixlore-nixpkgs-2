From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 02 Mar 2021 02:25:40 +0000
Message-ID: <112477.c788526915@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-788526915
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 I included your initial approach of just removing the git dirs in the fetch mix deps. Did that approach not work for some reason?
I like that approach because of its simplicity.
If we need to go all the way and re-use make_deterministic_repo, then we should probably abstract it into a function somewhere?

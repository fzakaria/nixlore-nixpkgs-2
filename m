From: "DavidRConnell" <DavidRConnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neo4j error: compgen not found
Date: Tue, 20 Jul 2021 20:52:27 +0000
Message-ID: <130112.c883700609@nixpkgs.nixlore.dev>
In-Reply-To: <130112@nixpkgs.nixlore.dev>
References: <130112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130112#issuecomment-883700609
X-GitHub-Login: DavidRConnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and moved where the compgen wrapper is so it's not in `${neo4j}/bin`. I think that's clearly the better solution.

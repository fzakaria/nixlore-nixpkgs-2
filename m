From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.graphql-engine: 2.0.5 -> 2.0.7
Date: Tue, 17 Aug 2021 11:12:47 +0000
Message-ID: <134404.c900206287@nixpkgs.nixlore.dev>
In-Reply-To: <134404@nixpkgs.nixlore.dev>
References: <134404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134404#issuecomment-900206287
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could also look into just using .overrideScope on graphql-engine for the resource-pool override instead of having to also specify it on pg-client. I imagine no one would depend on pg-client by itself.

Overriding in both places (as long as pg-client is exposed) is preferable though imo, as it makes debugging any issues easier.

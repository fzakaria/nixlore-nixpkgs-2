From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: hasura-graphql-engine: 2.0.10 -> 2.3.1
Date: Sun, 03 Apr 2022 13:18:59 +0000
Message-ID: <164253.c1086867430@nixpkgs.nixlore.dev>
In-Reply-To: <164253@nixpkgs.nixlore.dev>
References: <164253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164253#issuecomment-1086867430
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll merge this now since it reduces the amount of broken hasura-related packages to just one (graphql-engine itself) and let's us get rid of some overrides that were causing eval errors in the main branch.

Building it is pending https://github.com/hasura/graphql-engine/issues/8369 or a more elaborate set of overrides to downgrade to aeson 1.5.

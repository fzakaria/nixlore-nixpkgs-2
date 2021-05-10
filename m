From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak bson and mongoDB
Date: Mon, 10 May 2021 10:44:46 +0000
Message-ID: <122428.c836540671@nixpkgs.nixlore.dev>
In-Reply-To: <122428@nixpkgs.nixlore.dev>
References: <122428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122428#issuecomment-836540671
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also just apply this patch instead: [aske/bson@288cfac](https://github.com/aske/bson/commit/288cfac6c847af14f8009c878edc2f6f64357dc3)

This won't work I'm afraid since the patch is only applied after we already resolve the dependencies. We should ask upstream to release a new version or update the cabal file on hackage though.

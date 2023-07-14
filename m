From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocksdb: 7.10.2 -> 8.3.2
Date: Fri, 14 Jul 2023 23:37:39 +0000
Message-ID: <243546.c1636559680@nixpkgs.nixlore.dev>
In-Reply-To: <243546@nixpkgs.nixlore.dev>
References: <243546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243546#issuecomment-1636559680
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened an issue upstream for surreal asking them about the possible upgrade https://github.com/surrealdb/surrealdb/issues/2264
Would you mind waiting a week for their reply ?
If they don't reply, the other solution is to package speedb and use that as a backend for surrealdb.
On master surrealdb is on 8.1.1, so hopefully it's not too much of a stretch for them to upgrade.

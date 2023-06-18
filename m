From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_graphql: init at 1.2.2
Date: Sun, 18 Jun 2023 14:42:18 +0000
Message-ID: <237902.c1596172029@nixpkgs.nixlore.dev>
In-Reply-To: <237902@nixpkgs.nixlore.dev>
References: <237902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237902#issuecomment-1596172029
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the maintainer of pgrx replied that there was going to be instability for a while
https://github.com/tcdi/pgrx/issues/1173
since the pace of release fo pg_graphql is relatively slow, I'm not confident they'll be able to update this as fast as pgrx evolves.
I think it's best to put this PR back in draft unless there is massive demand for pg_graphql (if there is, I'll be happy to merge it).
For now I think it's best to wait a bit until pgrx stabilizes a bit so we don't have to maintain several versions of pgrx for the dependent crates.

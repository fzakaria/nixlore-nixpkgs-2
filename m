From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-migrations: 0.9.5 -> 0.9.8
Date: Wed, 31 May 2023 12:09:56 +0000
Message-ID: <235191.c1570095389@nixpkgs.nixlore.dev>
In-Reply-To: <235191@nixpkgs.nixlore.dev>
References: <235191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235191#issuecomment-1570095389
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

very weird failure caused by
```
 error: failed to sync
surrealdb-migrations-0.9.7-vendor.tar.gz>
surrealdb-migrations-0.9.7-vendor.tar.gz> Caused by:
surrealdb-migrations-0.9.7-vendor.tar.gz>   failed to download packages
surrealdb-migrations-0.9.7-vendor.tar.gz>
surrealdb-migrations-0.9.7-vendor.tar.gz> Caused by:
surrealdb-migrations-0.9.7-vendor.tar.gz>   failed to download replaced source registry `crates-io`
surrealdb-migrations-0.9.7-vendor.tar.gz>
surrealdb-migrations-0.9.7-vendor.tar.gz> Caused by:
surrealdb-migrations-0.9.7-vendor.tar.gz>   failed to verify the checksum of `surrealdb v1.0.0-beta.9+202
```
I've never seen this. 
I'm going to put this PR in draft and wait for the next release.

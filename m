From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Add support for PostgreSQL in database.createLocally
Date: Thu, 13 Apr 2023 11:06:16 +0000
Message-ID: <225196.r1383176160@nixpkgs.nixlore.dev>
In-Reply-To: <225196@nixpkgs.nixlore.dev>
References: <225196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225196#pullrequestreview-1383176160
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please update `nixos/tests/nextcloud/with-postgresql-and-redis.nix` to also use the `createLocally` feature? That way our test-suite automatically covers your change.

Also, please update the description of `database.createLocally`.

Other than that, LGTM.

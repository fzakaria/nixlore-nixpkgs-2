From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Sat, 15 Jan 2022 09:20:56 +0000
Message-ID: <152626.c1013649668@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1013649668
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a WIP implementation of the integration tests for every version on https://github.com/turion/nixpkgs/tree/cockroachdb. You can test by building:

```
nix-build nixos/release.nix -A tests.cockroachdb.cockroachdb_21_2
```

(And then change the version accordingly.)

Unfortunately, the tests for 20_2 and 21_1 fail! Not sure if this is because of my system not supporting the right kind of virtualization, or because they are broken since some time. Do they work for you?

Maybe we should have some simpler integration tests.

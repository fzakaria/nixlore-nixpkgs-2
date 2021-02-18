From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cassandra updates
Date: Thu, 18 Feb 2021 11:08:21 +0000
Message-ID: <113578.c781266590@nixpkgs.nixlore.dev>
In-Reply-To: <113578@nixpkgs.nixlore.dev>
References: <113578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113578#issuecomment-781266590
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113578` at da3bd95f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cassandra <https://gist.github.com/b1240627b30413db07170b9984340c72> (cassandra_3_11)
- cassandra_3_0 <https://gist.github.com/3e21e1bd5b70058e25c634352cc8ec71>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/nosql/cassandra/generic.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113578` at da3bd95f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cassandra <https://gist.github.com/9cb02bf93cacf1a3b7a55c589193399f> (cassandra_3_11)
- cassandra_3_0 <https://gist.github.com/28b1f6e067a30e09c05cb6bff7068323>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/nosql/cassandra/generic.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```

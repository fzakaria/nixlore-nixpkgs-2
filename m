From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arc_unpacker: 2019-01-28 -> 2021-05-17, add darwin build
Date: Mon, 17 May 2021 19:21:11 +0000
Message-ID: <123393.c842571410@nixpkgs.nixlore.dev>
In-Reply-To: <123393@nixpkgs.nixlore.dev>
References: <123393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123393#issuecomment-842571410
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The aarch64 failure may be due to a problem with the test. Maybe add a `doCheck = !stdenv.isAarch64` for now?

Done.

> The Darwin (x86_64) build worked like a charm.

Awesome! Did you test it locally or is that somehow visible from the checks on github? Only

```
arc_unpacker, arc_unpacker.passthru.tests on aarch64-linux
arc_unpacker, arc_unpacker.passthru.tests on x86_64-linux
```

looked like builds on those platforms to me, so I thought no build on darwin happened.

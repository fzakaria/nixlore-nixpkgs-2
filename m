From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-geth: 2020.12.02 -> 2021.01.01
Date: Fri, 15 Jan 2021 15:57:18 +0000
Message-ID: <109449.c761025349@nixpkgs.nixlore.dev>
In-Reply-To: <109449@nixpkgs.nixlore.dev>
References: <109449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109449#issuecomment-761025349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand whats going on with the build failure in your bot.

That is not a bot. It is just semi-automatic, not fully.

> This package builds fine for me locally:

```
hash mismatch in fixed-output derivation '/nix/store/zxskryvm4s2gffnqmg97phvs23xba71k-source.drv':
  specified: sha256-Xt4YbvFb+izvWUS54sLmSCNKLV/l/midnzTM28uhHcQ=
     got:    sha256-mvYmzCY7Pmv7esJSm72tXTTQmkTiFGL+etZXBk4Bpyg=
```

I do not have the hash specified in your change so it tried to download the repo and got a different one.

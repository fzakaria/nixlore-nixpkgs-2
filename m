From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: build with nss by default for signature support
Date: Mon, 24 May 2021 21:58:17 +0000
Message-ID: <124294.c847365406@nixpkgs.nixlore.dev>
In-Reply-To: <124294@nixpkgs.nixlore.dev>
References: <124294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124294#issuecomment-847365406
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mat2` failure is caused by a test failing, but that test is related to video format color representation, thus unlikely to be cause by poppler.

```console
$ hydra-check mat2
Build Status for nixpkgs.mat2.x86_64-linux on unstable
✖ (Dependency failed) mat2-0.12.1 from 2021-05-23 - https://hydra.nixos.org/build/143803553
```

`metadata-cleaner` fails due to depending on `mat2`.

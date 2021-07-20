From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node2nix: Remove `node_` prefix in buildNodePackage
Date: Tue, 20 Jul 2021 00:57:45 +0000
Message-ID: <129697.c882963109@nixpkgs.nixlore.dev>
In-Reply-To: <129697@nixpkgs.nixlore.dev>
References: <129697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129697#issuecomment-882963109
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a similar error on NixOS:

```
hash mismatch in fixed-output derivation '/nix/store/473jnv3r45c5wnn53hn69qbnqpfaib5d-58736093161f2d237c17e75a96529b018cd0ac64.patch':
  wanted: sha256:1c91qfqa6p4hzyafv5pq6rpgnny2805n007b1443gbqwrz5awz6n
  got:    sha256:0sif7803c9g6gjmmdniw5qxrq5igiz9nqdmdrcf1hxfi5x43a32h
```

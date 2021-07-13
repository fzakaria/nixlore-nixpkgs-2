From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clickhouse does not get built by Hydra
Date: Tue, 13 Jul 2021 14:36:32 +0000
Message-ID: <130101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130101
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clickhouse` fails to build on Hydra, but succeeds to build on my big machine on current commit 45fc7d4a35c5343e58541a7847f6415654ccbb37: https://hydra.nixos.org/build/147474186

* 2021-04-26 Last successful build 
* 2021-05-08 First broken build
* 2021-07-09 This build

Because of this, the `plausible` NixOS cannot be easily used, as `clickhouse` is a large build.

It says there `Status: Output limit exceeded`, but I don't know yet what to do about that yet.

CC @Ma27 @happysalada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130101

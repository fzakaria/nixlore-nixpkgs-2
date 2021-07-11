From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: disable incremental builds
Date: Sun, 11 Jul 2021 06:40:02 +0000
Message-ID: <129763.c877750143@nixpkgs.nixlore.dev>
In-Reply-To: <129763@nixpkgs.nixlore.dev>
References: <129763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129763#issuecomment-877750143
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running tests via the following command succeeded (is this the right command?):

```console
$ nix-build --expr 'let pkgs = import ./default.nix {}; in pkgs.callPackage ./pkgs/build-support/rust/build-rust-crate/test {}'
```

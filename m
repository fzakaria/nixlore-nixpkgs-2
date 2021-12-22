From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.56.1 -> 1.57.0
Date: Wed, 22 Dec 2021 10:03:11 +0000
Message-ID: <148358.c999445767@nixpkgs.nixlore.dev>
In-Reply-To: <148358@nixpkgs.nixlore.dev>
References: <148358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148358#issuecomment-999445767
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clippy` fails on `staging` and `staging-next` after f56f3f7dccb39d31bee9c8f6abb4b225a2b6cd9b `rustc: 1.56.1 -> 1.57.0`:

```
$ nix build -f. clippy -L
...
clippy> Executing cargoInstallPostBuildHook
clippy> cp: missing destination file operand after 'target/x86_64-unknown-linux-gnu/release-tmp/'
clippy> Try 'cp --help' for more information.
```

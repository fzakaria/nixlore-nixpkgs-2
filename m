From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling static node on aarch64-multiplatform errors with 'nodejs gyp: --disable-shared not found'
Date: Sat, 03 Jun 2023 02:16:38 +0000
Message-ID: <188743.c1574571417@nixpkgs.nixlore.dev>
In-Reply-To: <188743@nixpkgs.nixlore.dev>
References: <188743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188743#issuecomment-1574571417
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds on latest master b63c643631665264060c9bf31849dd6566e17e8f


```
nix-build -A pkgsCross.aarch64-multiplatform-musl.pkgsStatic.nodejs
/nix/store/pwilbd1m05jxs2cpq6d1pgwpk9myqvg4-nodejs-static-aarch64-unknown-linux-musl-18.16.0

```

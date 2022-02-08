From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revert: bootstrap-tools: disable iconv for the hello test
Date: Tue, 08 Feb 2022 00:42:59 +0000
Message-ID: <158530.c1032094086@nixpkgs.nixlore.dev>
In-Reply-To: <158530@nixpkgs.nixlore.dev>
References: <158530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158530#issuecomment-1032094086
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build pkgs/stdenv/darwin/make-bootstrap-tools.nix -A test` fails on aarch64-darwin with http://ix.io/3OZo

```ShellSession
$ nix log /nix/store/7hqwvbck1bkki936gfinnq3vza93hp0f-unpack.drv | ix
http://ix.io/3OZo
```

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport release-23.05] treewide: unpin go
Date: Fri, 02 Jun 2023 10:04:23 +0000
Message-ID: <235550.c1573479371@nixpkgs.nixlore.dev>
In-Reply-To: <235550@nixpkgs.nixlore.dev>
References: <235550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235550#issuecomment-1573479371
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloudflared:

```
https://cache.nixos.org/iwz6qn52mw1gxxqhz4wqns5hnc90zr7j.narinfo
https://cache.nixos.org/nar/112il1f7rsk6xp5drcimgiin0gyk0bd2qfbwyrynbxlgqf9qkgi2.nar.xz
https://cache.nixos.org/609jzfiva5bjigkclb77hrbwl5s70w51.narinfo
unpacking sources
unpacking source archive /nix/store/iwz6qn52mw1gxxqhz4wqns5hnc90zr7j-source
source root is source
patching sources
configuring
building
Building subPackage ./carrier
Building subPackage ./cfapi
Building subPackage ./cfio
Building subPackage ./cmd/cloudflared
# github.com/lucas-clemente/quic-go/internal/qtls
vendor/github.com/lucas-clemente/quic-go/internal/qtls/go120.go:6:13: cannot use "The version of quic-go you're using can't be built on Go 1.20 yet. For more details, please see https://github.com/lucas-clemente/quic-go/wiki/quic-go-and-Go-versions." (untyped string constant "The version of quic-go you're using can't be built on Go 1.20 yet. F...) as int value in variable declaration
```

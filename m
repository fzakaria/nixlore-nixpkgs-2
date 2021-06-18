From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra failure] attribute 'elkPackages' missing, at /build/source/pkgs/tools/misc/logstash/6.x.nix:58:30
Date: Fri, 18 Jun 2021 08:59:35 +0000
Message-ID: <127274.c863880073@nixpkgs.nixlore.dev>
In-Reply-To: <127274@nixpkgs.nixlore.dev>
References: <127274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127274#issuecomment-863880073
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit you found shows a different error for me:
```
$ nix build -f pkgs/top-level/release.nix tarball
error: syntax error, unexpected OR, at $nixpkgs/pkgs/servers/x11/xorg/default.nix:3135:1
```

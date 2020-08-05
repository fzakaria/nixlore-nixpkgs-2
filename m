From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartd: fix description for docbook
Date: Wed, 05 Aug 2020 23:19:18 +0000
Message-ID: <94757.c669593596@nixpkgs.nixlore.dev>
In-Reply-To: <94757@nixpkgs.nixlore.dev>
References: <94757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94757#issuecomment-669593596
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docbook now runs again:
```
[16:18:45] jon@jon-desktop /home/jon/projects/nixpkgs (fix-smartd-docbook)
$ nix-build nixos/release.nix -A manual.x86_64-linux
/nix/store/gqlpwaj92rm8my1vjavx62n035y962nj-nixos-manual-html
```

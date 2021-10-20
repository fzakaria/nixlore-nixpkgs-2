From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: 0.140.1 -> 0.141.0
Date: Wed, 20 Oct 2021 13:56:06 +0000
Message-ID: <141391.c947692691@nixpkgs.nixlore.dev>
In-Reply-To: <141391@nixpkgs.nixlore.dev>
References: <141391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141391#issuecomment-947692691
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried 
`nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/pull/141391/head -p helmfile --run 'helmfile version'`

and:
```
[...]
stripping (with command strip and flags -S) in /nix/store/8avn76a01j6lbfh1y7m93jpyi5d9pd1n-helmfile-0.141.0/bin
patching script interpreter paths in /nix/store/8avn76a01j6lbfh1y7m93jpyi5d9pd1n-helmfile-0.141.0
checking for references to /build/ in /nix/store/8avn76a01j6lbfh1y7m93jpyi5d9pd1n-helmfile-0.141.0...
helmfile version 0.141.0
```
LGTM.

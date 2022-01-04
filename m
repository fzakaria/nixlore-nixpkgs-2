From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: radicale 3.1.0 fails to build on ZFS
Date: Tue, 04 Jan 2022 20:50:46 +0000
Message-ID: <153473.c1005161089@nixpkgs.nixlore.dev>
In-Reply-To: <153473@nixpkgs.nixlore.dev>
References: <153473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153473#issuecomment-1005161089
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build from that commit 

```
[12:49:48] jon@nixos ~/projects/nixpkgs ((a06f28189a0...))
$ nix-build -A radicale --check
...
/nix/store/2w33b2dxqi3gr8jhi27dacasny3fqrn3-radicale-3.1.0
```

nix store is zfs backed

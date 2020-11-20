From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging] python3Packages.jaraco*: fix namespace issues, fix ceph
Date: Fri, 20 Nov 2020 18:58:25 +0000
Message-ID: <104405.c731351179@nixpkgs.nixlore.dev>
In-Reply-To: <104405@nixpkgs.nixlore.dev>
References: <104405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104405#issuecomment-731351179
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[10:58:14] jon@nixos ~/projects/nixpkgs (fix-jaraco-pkgs)
$ nix-build -E 'with import ./. { config = {}; overlays = []; }; python3.withPackages (ps: with ps; [ jaraco_functools jaraco_collections])'
/nix/store/hz147pqfvgdxrr3qwimazag4yvabkx4w-python3-3.8.6-env
[10:58:15] jon@nixos ~/projects/nixpkgs (fix-jaraco-pkgs)
```

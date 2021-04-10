From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable broken on freebsd
Date: Sat, 10 Apr 2021 19:28:29 +0000
Message-ID: <119075.c817191240@nixpkgs.nixlore.dev>
In-Reply-To: <119075@nixpkgs.nixlore.dev>
References: <119075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119075#issuecomment-817191240
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducer on master:

```
$ nix-env -qaP -f /path/to/nixpkgs --argstr system x86_64-freebsd
error: attribute 'override' missing, at /home/lukas/src/nix/nixpkgs/pkgs/top-level/all-packages.nix:12387:5
```

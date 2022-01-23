From: "soulomoon" <soulomoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell broken when no nixpkgs flake or in NIX_PATH, and system's bash < 4.4
Date: Sun, 23 Jan 2022 00:40:01 +0000
Message-ID: <155706.c1019384989@nixpkgs.nixlore.dev>
In-Reply-To: <155706@nixpkgs.nixlore.dev>
References: <155706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155706#issuecomment-1019384989
X-GitHub-Login: soulomoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

similar error here in m1 macos.
```
nix-shell -p nix-info --run "nix-info -m" -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz
/nix/store/2j6pxz2dk7xx0jw6jc60rizk46i4r5v1-stdenv-darwin/setup: line 20: shopt: inherit_errexit: invalid shell option name
/private/tmp/nix-shell-50792-0/rc: line 1: rm: No such file or directory
```

update bash solved it

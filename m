From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: build with cryptsetup and cryptsetup-generators"
Date: Sat, 29 Aug 2020 04:09:27 +0000
Message-ID: <96575.c683232928@nixpkgs.nixlore.dev>
In-Reply-To: <96575@nixpkgs.nixlore.dev>
References: <96575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96575#issuecomment-683232928
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -I "nixpkgs=$(pwd)" nixos/tests/installer.nix -A 'luksroot'
```
^ This succeeded, so I'm willing to say that this revert fixes the issue.

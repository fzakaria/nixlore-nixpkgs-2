From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install packages in user environment anymore on NixOS (22.05) `error: this derivation has bad 'meta.outputsToInstall' `
Date: Sun, 04 Sep 2022 10:28:21 +0000
Message-ID: <189555.c1236306725@nixpkgs.nixlore.dev>
In-Reply-To: <189555@nixpkgs.nixlore.dev>
References: <189555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189555#issuecomment-1236306725
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be relevant
https://discourse.nixos.org/t/error-this-derivation-has-bad-meta-outputstoinstall/20019/2

Also, just in case, have you tried:
```shell
nix-env --rollback
```

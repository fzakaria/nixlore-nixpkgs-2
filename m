From: "lhanson" <lhanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuxguitar fails to start
Date: Mon, 04 Nov 2024 19:37:04 +0000
Message-ID: <227206.c2455545920@nixpkgs.nixlore.dev>
In-Reply-To: <227206@nixpkgs.nixlore.dev>
References: <227206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227206#issuecomment-2455545920
X-GitHub-Login: lhanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stable works for me, unstable fails to start and provides no output:

```shell
$ tuxguitar
$ echo $?
0
$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.96, NixOS, 23.11 (Tapir), 23.11.20240709.205fd42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

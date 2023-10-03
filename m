From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: paperless-scheduler.service fails to start: Failed to set up mount namespacing
Date: Tue, 03 Oct 2023 19:35:55 +0000
Message-ID: <258823.c1745601439@nixpkgs.nixlore.dev>
In-Reply-To: <258823@nixpkgs.nixlore.dev>
References: <258823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258823#issuecomment-1745601439
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 habe die selbe fehlermeldung

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.11 (Tapir), 23.11pre531320.0c7ffbc66e6d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

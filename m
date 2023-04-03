From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-screensaver suspend` doesn't work
Date: Mon, 03 Apr 2023 14:00:13 +0000
Message-ID: <201346.c1494374881@nixpkgs.nixlore.dev>
In-Reply-To: <201346@nixpkgs.nixlore.dev>
References: <201346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201346#issuecomment-1494374881
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230331.3364b5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

From: "FranciscoKurpiel" <FranciscoKurpiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildFHSUserEnv` doesn't works with nix-shell shebang `-i` pattern
Date: Tue, 20 Dec 2022 14:18:49 +0000
Message-ID: <153693.c1359436087@nixpkgs.nixlore.dev>
In-Reply-To: <153693@nixpkgs.nixlore.dev>
References: <153693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153693#issuecomment-1359436087
X-GitHub-Login: FranciscoKurpiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale; The issue affects me as well. Also can't use `nix-shell --run "command"`, making `buildFHSUserEnv` quite limited.

```
➜  events3 git:(nix) ✗ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 22.11 (Raccoon), 22.11.968.9d692a724e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - channels(xyko): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

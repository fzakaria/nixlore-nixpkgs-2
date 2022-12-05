From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi does not enable "Hardware acceleration" and WebGL.
Date: Mon, 05 Dec 2022 16:39:30 +0000
Message-ID: <204109.c1337692959@nixpkgs.nixlore.dev>
In-Reply-To: <204109@nixpkgs.nixlore.dev>
References: <204109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204109#issuecomment-1337692959
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, running vivaldi with `--enable-gl=desktop` worked for me.

```
user@system ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.466.596a8e828c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

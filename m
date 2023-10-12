From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Thu, 12 Oct 2023 21:47:18 +0000
Message-ID: <253203.c1760407636@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1760407636
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus Apologies for such a long delay! I believe I've addressed most of the feedback, other than the `version` attribute change.

Concerning the error messages on startup, that is definitely concerning;  I've not experienced the same. Do you mind sharing what version of NixOS/nixpkgs you're on? Here's mine:

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10, NixOS, 22.11 (Raccoon), 22.11.20221130.4d2b37a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.05pre376605.f419dc5763c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

$ nix registry list
user   flake:nixpkgs github:NixOS/nixpkgs/78058d810644f5ed276804ce7ea9e82d92bee293
```

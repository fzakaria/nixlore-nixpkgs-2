From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add ts-node
Date: Mon, 11 Apr 2022 21:58:43 +0000
Message-ID: <168297.r938634192@nixpkgs.nixlore.dev>
In-Reply-To: <168297@nixpkgs.nixlore.dev>
References: <168297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168297#pullrequestreview-938634192
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@onny : There most likely is something missing. I get the following error when I attempt to test this PR:

```bash
$ gh pr checkout 168297From github.com:NixOS/nixpkgs
 * branch                    refs/pull/168297/head -> FETCH_HEAD
Already up to date.

$ nix-shell -I nixpkgs=. -p nodejs -p nodePackages.npm -p nodePackages.typescript -p nodePackages.ts-node
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: attribute 'ts-node' missing, at /home/rgauthier/dev/nixpkgs_latest/pkgs/development/node-packages/default.nix:462:15
(use '--show-trace' to show detailed location information)
```

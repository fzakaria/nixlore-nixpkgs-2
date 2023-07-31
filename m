From: "denisrosca" <denisrosca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: man-pages (options-docbook tag mismatch)
Date: Mon, 31 Jul 2023 18:30:29 +0000
Message-ID: <245772.c1658933609@nixpkgs.nixlore.dev>
In-Reply-To: <245772@nixpkgs.nixlore.dev>
References: <245772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245772#issuecomment-1658933609
X-GitHub-Login: denisrosca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here.

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

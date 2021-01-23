From: "tommy4st" <tommy4st@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable F2FS compression
Date: Sat, 23 Jan 2021 12:58:10 +0000
Message-ID: <110542.c765992724@nixpkgs.nixlore.dev>
In-Reply-To: <110542@nixpkgs.nixlore.dev>
References: <110542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110542#issuecomment-765992724
X-GitHub-Login: tommy4st
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you test out this branch @tommy4st?

If I did  it the correct way (clone the branch and run `nixos-rebuild -I $branch-path switch`), then everything works as expected. I can now assign the compress attribute and read the file.

`nix-info` shows:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.6-zen1, NixOS, 21.03.git.9d342077cd7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre265130.f217c0ea7c1, home-manager, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

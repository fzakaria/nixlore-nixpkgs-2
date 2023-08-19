From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.12_=E2=86=92_2.1.13-unstable-2?= =?utf-8?q?023-08-02?=
Date: Sat, 19 Aug 2023 15:42:48 +0000
Message-ID: <246300.c1685031099@nixpkgs.nixlore.dev>
In-Reply-To: <246300@nixpkgs.nixlore.dev>
References: <246300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246300#issuecomment-1685031099
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magneticflux- 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/zfs/unstable.nix#L20-L22

Historically & according to this comment, zfsUnstable points to the most recent staging. If you’re here because you too would like to keep on the latest stable Linux kernel, I too am not sure what the hold up is as this unstable is _supposed_ to follow latest staging from OpenZFS. On that note: tested on 6.4.11 with success too. I’ve been rebasing often tho because I’m using this branch as my machines’ Nixpkgs while I await a merge to stay with 6.4.x.

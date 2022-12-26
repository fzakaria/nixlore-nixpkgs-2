From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_net: 2.0.1 -> 2.2.0
Date: Mon, 26 Dec 2022 18:06:45 +0000
Message-ID: <207572.r1230189995@nixpkgs.nixlore.dev>
In-Reply-To: <207572@nixpkgs.nixlore.dev>
References: <207572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207572#pullrequestreview-1230189995
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM other than the two (new) failures, assuming these packages need to be updated to support the latest version of `SDL2_net`.

Result of `nixpkgs-review pr 207572` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- lzwolf
- wesnoth (wesnoth-dev)

  17 packages built:

- SDL2_net
- alephone
- blobwars
- chocolateDoom
- crispyDoom
- dosbox-staging
- eternity
- hedgewars
- jumpnbump
- maelstrom
- manaplus
- mednafen
- mednaffe
- opentyrian
- prboom-plus
- rocksndiamonds
- ultrastardx

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>

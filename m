From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/boot-media: soft-force entire fs layout
Date: Thu, 05 Aug 2021 12:23:24 +0000
Message-ID: <132583.c893416176@nixpkgs.nixlore.dev>
In-Reply-To: <132583@nixpkgs.nixlore.dev>
References: <132583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132583#issuecomment-893416176
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a decent enough approach, if you could document in `nixos/doc/manual/development/building-nixos.chapter.md`:
 - the possibility to derive image from a host config
 - how to use the right priorities for filesystems
 - difference between netboot and cd in this regard
 - how to invoke nix to build such an image

Without docs, it wouldn't be nearly as valuable to the community.

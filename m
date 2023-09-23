From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Sat, 23 Sep 2023 08:17:28 +0000
Message-ID: <253428.rc1334942053@nixpkgs.nixlore.dev>
In-Reply-To: <253428.rc1332356091@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev> <253428.rc1332356091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#discussion_r1334942053
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
> @@ -1,4 +1,5 @@
> -{ config, lib, pkgs, ... }:
> +{ config, lib, options, pkgs, ... }:  # XXX migration code for freeform settings: `options` can be removed after 23.11

I changed the comment to indicate the year 2025.  That should be plenty of time.

(Also rebased onto current `nixos-unstable` and re-ran all tests)

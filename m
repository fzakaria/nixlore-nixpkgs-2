From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Thu, 21 Sep 2023 01:59:48 +0000
Message-ID: <253428.rc1332356091@nixpkgs.nixlore.dev>
In-Reply-To: <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev> <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#discussion_r1332356091
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
> @@ -1,4 +1,5 @@
> -{ config, lib, pkgs, ... }:
> +{ config, lib, options, pkgs, ... }:  # XXX migration code for freeform settings: `options` can be removed after 23.11

Since there is (as far as I know) no formal deprecation policy, it may be best to keep the migration code around for a release or three.

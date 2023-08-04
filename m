From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Fri, 04 Aug 2023 00:03:15 +0000
Message-ID: <244941.rc1283830516@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1283830516
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,998 +1,196 @@
>  { config, lib, pkgs, ... }:
> -

Nit: this is a needless formatting change.

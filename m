From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcumgr: init at unstable-2022-10-04
Date: Thu, 22 Feb 2024 00:04:09 +0000
Message-ID: <244930.rc1498457413@nixpkgs.nixlore.dev>
In-Reply-To: <244930.rc1498296506@nixpkgs.nixlore.dev>
References: <244930@nixpkgs.nixlore.dev> <244930.rc1498296506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244930#discussion_r1498457413
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mcumgr/default.nix b/pkgs/tools/admin/mcumgr/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoModule, fetchFromGitHub, testers, mcumgr }:
> +
> +buildGoModule rec {
> +  pname = "mcumgr";
> +  version = "unstable-2022-10-04";

Not a style change, it is now documented.
`version` **should** start with a digit.

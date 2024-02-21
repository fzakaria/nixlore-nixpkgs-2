From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcumgr: init at unstable-2022-10-04
Date: Wed, 21 Feb 2024 23:59:30 +0000
Message-ID: <244930.rc1498454734@nixpkgs.nixlore.dev>
In-Reply-To: <244930.rc1498296506@nixpkgs.nixlore.dev>
References: <244930@nixpkgs.nixlore.dev> <244930.rc1498296506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244930#discussion_r1498454734
X-GitHub-Login: kloenk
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

is this a new style change? did not see it like that before

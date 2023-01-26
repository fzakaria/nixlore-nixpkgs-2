From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvq: init at 1.17.11
Date: Thu, 26 Jan 2023 20:26:16 +0000
Message-ID: <212722.rc1088307249@nixpkgs.nixlore.dev>
In-Reply-To: <212722.rc1088257173@nixpkgs.nixlore.dev>
References: <212722@nixpkgs.nixlore.dev> <212722.rc1088257173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212722#discussion_r1088307249
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/csvq/default.nix b/pkgs/development/tools/csvq/default.nix
> @@ -0,0 +1,25 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  pname = "csvq";
> +  version = "1.17.1";

> Why not use the latest version? ([`1.17.11`](https://github.com/mithrandie/csvq/releases/tag/v1.17.11))

Typo, fixing.

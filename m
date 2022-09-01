From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf-language-server: init at unstable-2022-08-19
Date: Thu, 01 Sep 2022 18:50:16 +0000
Message-ID: <189307.rc960996293@nixpkgs.nixlore.dev>
In-Reply-To: <189307.patch.868783936a5d@nixpkgs.nixlore.dev>
References: <189307@nixpkgs.nixlore.dev> <189307.patch.868783936a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189307#discussion_r960996293
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf-language-server/default.nix b/pkgs/development/tools/buf-language-server/default.nix
> @@ -0,0 +1,23 @@
> +{ pkgs, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "buf-language-server";
> +  version = "6f08a7eed22c5a178cb55613f454319e09be112c";

This should be `unstable-YYYY-MM-DD` if no upstream tag is specified.

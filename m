From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upspin: init at unstable-2023-02-05
Date: Fri, 07 Apr 2023 03:42:11 +0000
Message-ID: <224850.rc1160413351@nixpkgs.nixlore.dev>
In-Reply-To: <224850.rc1159248139@nixpkgs.nixlore.dev>
References: <224850@nixpkgs.nixlore.dev> <224850.rc1159248139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224850#discussion_r1160413351
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/upspin/default.nix b/pkgs/tools/filesystems/upspin/default.nix
> @@ -0,0 +1,27 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  pname = "upspin";
> +  version = "unstable-2023-02-05";

This is my mistake, forget it.
See https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming

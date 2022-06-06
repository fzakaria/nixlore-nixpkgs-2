From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2021-07-09
Date: Mon, 06 Jun 2022 23:21:24 +0000
Message-ID: <176565.rc890640503@nixpkgs.nixlore.dev>
In-Reply-To: <176565.patch.13712fce0efb@nixpkgs.nixlore.dev>
References: <176565@nixpkgs.nixlore.dev> <176565.patch.13712fce0efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176565#discussion_r890640503
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, pkgs, ... }:
> +pkgs.stdenv.mkDerivation rec {
> +    pname = "gmqcc";
> +    version = "297eab9";

not a valid version, for intermediate commits you do something like  unstable-yyyy-mm-dd

idk right now the reference, people might comment here later

edit: confirmed, it's `unstable-yyyy-mm-dd`, like `unstable-2022-06-06` for today
just pick the commit date

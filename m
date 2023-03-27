From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newcomputermodern: init at 4.4
Date: Mon, 27 Mar 2023 18:22:01 +0000
Message-ID: <223417.rc1149638017@nixpkgs.nixlore.dev>
In-Reply-To: <223417.rc1149608604@nixpkgs.nixlore.dev>
References: <223417@nixpkgs.nixlore.dev> <223417.rc1149608604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223417#discussion_r1149638017
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/newcomputermodern/default.nix b/pkgs/data/fonts/newcomputermodern/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenvNoCC, fetchzip, texlive }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "newcomputermodern";
> +  version = "4.4";

Fixed!

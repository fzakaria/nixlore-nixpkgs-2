From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sgrep: init at 1.94a
Date: Fri, 19 Aug 2022 14:17:56 +0000
Message-ID: <180874.rc950239009@nixpkgs.nixlore.dev>
In-Reply-To: <180874.rc949878971@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev> <180874.rc949878971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874#discussion_r950239009
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgrep/default.nix b/pkgs/tools/text/sgrep/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, sgrep, fetchurl, runCommand, lib, m4, makeWrapper }:

Ah, you mean a blank line between the arguments and the function body? Sure, let’s add it. Is this missing from the “coding conventions” section of the docs btw., or am I just overlooking it? If it’s missing I could try to add it later.

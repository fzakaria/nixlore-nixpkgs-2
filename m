From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: init at 1.5
Date: Tue, 23 Feb 2021 20:23:21 +0000
Message-ID: <114156.rc581361990@nixpkgs.nixlore.dev>
In-Reply-To: <114156.rc581347637@nixpkgs.nixlore.dev>
References: <114156@nixpkgs.nixlore.dev> <114156.rc581347637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114156#discussion_r581361990
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bdfresize/default.nix b/pkgs/tools/misc/bdfresize/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bdfresize";
> +  version = "1.5";

I don't know about any alternatives. There are probably GUI programs around that provide all the functionality of bdfresize, but I'd like to resize fonts programmatically from within a Nix builder. If you can point me to a maintained alternative then I would be happy to package that instead.

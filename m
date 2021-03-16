From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.git: 3.3.0 -> 3.3.2; decompress: 1.2.0 -> 1.3.0; duff: 0.3 -> 0.4; and related updates
Date: Tue, 16 Mar 2021 11:41:52 +0000
Message-ID: <116486.rc595090279@nixpkgs.nixlore.dev>
In-Reply-To: <116486.rc594961407@nixpkgs.nixlore.dev>
References: <116486@nixpkgs.nixlore.dev> <116486.rc594961407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116486#discussion_r595090279
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hxd/default.nix b/pkgs/development/ocaml-modules/hxd/default.nix
> @@ -1,36 +1,37 @@
>  { lib, buildDunePackage, fetchurl
> -, dune-configurator, cmdliner, angstrom
> -, rresult, stdlib-shims, fmt, fpath
> +, dune-configurator, cmdliner
> +, withLwt ? true, lwt

Out of curiosity: What is the issue with 4.06 and lwt?

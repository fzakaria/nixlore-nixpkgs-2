From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Fri, 11 Aug 2023 10:49:32 +0000
Message-ID: <248155.rc1291195087@nixpkgs.nixlore.dev>
In-Reply-To: <248155.rc1291129152@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.rc1291129152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1291195087
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildDunePackage rec {
> +  pname = "ocaml-protoc-plugin";
> +  version = "4.3.1";
> +
> +  duneVersion = "3";
> +
> +  minimalOcamlVersion = "4.13";
> +

Build makes use of dune 3.2 (as specified in the [opam file](https://github.com/issuu/ocaml-protoc-plugin/blob/9a3b3d20ec0a8823fbbf39a242b43482baec1b66/ocaml-protoc-plugin.opam)) and ocaml version 4.08. I fixed the minimal ocaml version, but I believe that specifying the dune version is not a problem, right?

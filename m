From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocamlformat 0 25 1
Date: Tue, 25 Apr 2023 17:12:21 +0000
Message-ID: <227229.rc1176810805@nixpkgs.nixlore.dev>
In-Reply-To: <227229.patch.3833306fc4c1@nixpkgs.nixlore.dev>
References: <227229@nixpkgs.nixlore.dev> <227229.patch.3833306fc4c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227229#discussion_r1176810805
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-lib.nix b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat-lib.nix
> @@ -0,0 +1,26 @@
> [...]
> +  inherit src version;
> +
> +  minimalOCamlVersion = "4.08";
> +  duneVersion = "3";
> +
> +  nativeBuildInputs = [ menhir ];
> +
> +  buildInputs = library_deps;

I think that this should be propagated build inputs. Right? @vbgl

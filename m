From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocamlformat 0 25 1
Date: Tue, 25 Apr 2023 21:05:51 +0000
Message-ID: <227229.rc1177055796@nixpkgs.nixlore.dev>
In-Reply-To: <227229.rc1176810805@nixpkgs.nixlore.dev>
References: <227229@nixpkgs.nixlore.dev> <227229.rc1176810805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227229#discussion_r1177055796
X-GitHub-Login: Julow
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

That looks right, thanks!

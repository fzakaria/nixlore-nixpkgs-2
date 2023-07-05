From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlformat: Move into 'ocamlPackages'
Date: Wed, 05 Jul 2023 15:48:24 +0000
Message-ID: <241708.rc1253310657@nixpkgs.nixlore.dev>
In-Reply-To: <241708.rc1253293844@nixpkgs.nixlore.dev>
References: <241708@nixpkgs.nixlore.dev> <241708.rc1253293844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241708#discussion_r1253310657
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix
> @@ -2,11 +2,7 @@
>  
>  with ocaml-ng.ocamlPackages;

Good catch thanks!

This bug was here before and made the library incompatible when using a non-default version. Fixed!

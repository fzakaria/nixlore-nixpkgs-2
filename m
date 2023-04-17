From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uring: init at 0.5
Date: Mon, 17 Apr 2023 14:05:49 +0000
Message-ID: <220865.rc1168754807@nixpkgs.nixlore.dev>
In-Reply-To: <220865.rc1168223081@nixpkgs.nixlore.dev>
References: <220865@nixpkgs.nixlore.dev> <220865.rc1168223081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220865#discussion_r1168754807
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildDunePackage rec {
> +  pname = "uring";
> +  version = "0.5";
> +
> +  minimalOCamlVersion = "4.12";
> +  duneVersion = "3";
> +
> +  src = builtins.fetchurl {

The CI bot has strong feelings:

>  error: access to URI 'https://github.com/ocaml-multicore/ocaml-uring/releases/download/v0.5/uring-0.5.tbz' is forbidden in restricted mode

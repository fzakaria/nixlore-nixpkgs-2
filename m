From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uring: init at 0.5
Date: Mon, 17 Apr 2023 16:57:46 +0000
Message-ID: <220865.rc1169027447@nixpkgs.nixlore.dev>
In-Reply-To: <220865.rc1168223081@nixpkgs.nixlore.dev>
References: <220865@nixpkgs.nixlore.dev> <220865.rc1168223081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220865#discussion_r1169027447
X-GitHub-Login: toastal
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

Ha. I didn't mean it like that. I _meant_ to make this change immediately, but had to catch folks for lunch and forgot. Updated.

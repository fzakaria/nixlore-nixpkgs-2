From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uring: init at 0.5
Date: Sun, 19 Mar 2023 20:20:16 +0000
Message-ID: <220865.rc1141462690@nixpkgs.nixlore.dev>
In-Reply-To: <220865.rc1134589550@nixpkgs.nixlore.dev>
References: <220865@nixpkgs.nixlore.dev> <220865.rc1134589550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220865#discussion_r1141462690
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +buildDunePackage {
> +  inherit pname;
> +  inherit (param) version;
> +
> +  minimalOCamlVersion = "4.12";
> +  duneVersion = "3";
> +
> +  src = fetchFromGitHub {

Why is fetchurl preferred over fetchFromGitHub?

From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt-canceler: init at 0.2
Date: Wed, 07 Jul 2021 10:52:56 +0000
Message-ID: <129513.rc665261486@nixpkgs.nixlore.dev>
In-Reply-To: <129513.rc665198630@nixpkgs.nixlore.dev>
References: <129513@nixpkgs.nixlore.dev> <129513.rc665198630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129513#discussion_r665261486
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt-canceler/default.nix b/pkgs/development/ocaml-modules/lwt-canceler/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildDunePackage, lwt }:
> +
> +buildDunePackage {
> +  pname = "lwt-canceler";
> +  version = "0.2";
> +
> +  src = builtins.fetchurl {
> +    url = https://gitlab.com/nomadic-labs/lwt-canceler/-/archive/v0.2/lwt-canceler-v0.2.tar.gz;

Did not know it existed, these archives are what opam points to. But if you rather I use `fetchFromGitLab` I can change all my PRs to use that

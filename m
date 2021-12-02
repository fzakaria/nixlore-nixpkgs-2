From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafkactl: init at 1.23.1
Date: Thu, 02 Dec 2021 20:38:36 +0000
Message-ID: <148041.rc761448079@nixpkgs.nixlore.dev>
In-Reply-To: <148041.rc760399811@nixpkgs.nixlore.dev>
References: <148041@nixpkgs.nixlore.dev> <148041.rc760399811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148041#discussion_r761448079
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafkactl/default.nix b/pkgs/development/tools/kafkactl/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +let
> +  owner = "deviceinsight";
> +in
> +  buildGoPackage rec {

Awesome! It was just off my radar that there is a `buildGoModule` now 🎉

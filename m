From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Thu, 25 Mar 2021 23:56:01 +0000
Message-ID: <117545.rc601911820@nixpkgs.nixlore.dev>
In-Reply-To: <117545@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r601911820
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/uwuify/default.nix b/pkgs/tools/text/uwuify/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, rustPlatform, ... }:
> +
> +let
> +  version = "0.1.0";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "uwu";
> +  inherit version;

Hm, is there a reason you're not declaring the version directly?

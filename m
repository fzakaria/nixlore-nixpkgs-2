From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nali: init at 0.3.1
Date: Mon, 25 Oct 2021 12:11:14 +0000
Message-ID: <142832.rc735536359@nixpkgs.nixlore.dev>
In-Reply-To: <142832.rc735509509@nixpkgs.nixlore.dev>
References: <142832@nixpkgs.nixlore.dev> <142832.rc735509509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142832#discussion_r735536359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nali-go/default.nix b/pkgs/tools/networking/nali-go/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  pname = "nali-go";

nali is free.

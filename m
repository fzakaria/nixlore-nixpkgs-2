From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hosts-bl: init at 0-unstable-2024-11-17
Date: Tue, 29 Oct 2024 17:34:48 +0000
Message-ID: <245669.rc1821282953@nixpkgs.nixlore.dev>
In-Reply-To: <245669@nixpkgs.nixlore.dev>
References: <245669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245669#discussion_r1821282953
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hosts-bl/default.nix b/pkgs/tools/networking/hosts-bl/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "Hosts-BL";
> +  version = builtins.substring 0 7 src.rev;

Usually we would use `0-unstable-YYYY-MM-DD` with the date of commit

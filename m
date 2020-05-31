From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopacked - init at 0.4.1
Date: Sun, 31 May 2020 18:35:40 +0000
Message-ID: <89177.rc432972481@nixpkgs.nixlore.dev>
In-Reply-To: <89177.patch.7c7fc820777a@nixpkgs.nixlore.dev>
References: <89177@nixpkgs.nixlore.dev> <89177.patch.7c7fc820777a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89177#discussion_r432972481
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopacked/default.nix b/pkgs/applications/misc/gopacked/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "gopacked";
> +  version = "0.4.1";
> +
> +  subPackages = [ ];

What happens if you remove this?

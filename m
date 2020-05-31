From: "foxit64" <foxit64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopacked - init at 0.4.1
Date: Sun, 31 May 2020 19:11:58 +0000
Message-ID: <89177.rc432975266@nixpkgs.nixlore.dev>
In-Reply-To: <89177.rc432972481@nixpkgs.nixlore.dev>
References: <89177@nixpkgs.nixlore.dev> <89177.rc432972481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89177#discussion_r432975266
X-GitHub-Login: foxit64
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

Works perfectly without "SubPackages" = fixed!

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: init at 0.2.0
Date: Wed, 09 Jun 2021 22:06:59 +0000
Message-ID: <126299.rc648716748@nixpkgs.nixlore.dev>
In-Reply-To: <126299.patch.1ddb51fd01ee@nixpkgs.nixlore.dev>
References: <126299@nixpkgs.nixlore.dev> <126299.patch.1ddb51fd01ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126299#discussion_r648716748
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "slides";
> +  version = "0.1.1";

[0.1.2](https://github.com/maaslalani/slides/releases/tag/v0.1.2) seems to be the latest release.

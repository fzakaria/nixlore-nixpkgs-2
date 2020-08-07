From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lokalise2: init at 2.6.0
Date: Fri, 07 Aug 2020 04:56:21 +0000
Message-ID: <93546.rc466820614@nixpkgs.nixlore.dev>
In-Reply-To: <93546.patch.5dac01f4e663@nixpkgs.nixlore.dev>
References: <93546@nixpkgs.nixlore.dev> <93546.patch.5dac01f4e663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93546#discussion_r466820614
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lokalise2-cli/default.nix b/pkgs/tools/misc/lokalise2-cli/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "lokalise2-cli";
> +  version = "2.6.0";
> +
> +  goPackagePath = "github.com/lokalise/lokalise-cli-2-go";

this doesn't get used with `buildGoModule`

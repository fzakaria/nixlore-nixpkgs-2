From: "HarryMakes" <HarryMakes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Mon, 24 Aug 2020 06:17:52 +0000
Message-ID: <91552.rc475364928@nixpkgs.nixlore.dev>
In-Reply-To: <91552.rc474697822@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev> <91552.rc474697822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#discussion_r475364928
X-GitHub-Login: HarryMakes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itm-tools/default.nix b/pkgs/development/tools/misc/itm-tools/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkg-config }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "itm-tools";
> +  version = "2019-11-15";

Thanks... but I can't find the option (checkbox) for allowing edits from maintainers now. Not sure how.

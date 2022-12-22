From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo2junit: init at 0.1.12
Date: Thu, 22 Dec 2022 16:51:31 +0000
Message-ID: <170754.rc1055657069@nixpkgs.nixlore.dev>
In-Reply-To: <170754.patch.62f1c406b75c@nixpkgs.nixlore.dev>
References: <170754@nixpkgs.nixlore.dev> <170754.patch.62f1c406b75c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170754#discussion_r1055657069
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo2junit/default.nix b/pkgs/development/tools/rust/cargo2junit/default.nix
> @@ -0,0 +1,22 @@
> +{ fetchFromGitHub, lib, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo2junit";
> +  version = "0.1.10";

could you bump this to 0.1.12 ?

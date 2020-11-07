From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssmsh: init at 1.4.3
Date: Sat, 07 Nov 2020 15:52:11 +0000
Message-ID: <103052.rc519190593@nixpkgs.nixlore.dev>
In-Reply-To: <103052.patch.e7ce7e370abc@nixpkgs.nixlore.dev>
References: <103052@nixpkgs.nixlore.dev> <103052.patch.e7ce7e370abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103052#discussion_r519190593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ssmsh/default.nix b/pkgs/tools/admin/ssmsh/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoModule, fetchurl }:
> +
> +buildGoModule rec {
> +  pname = "ssmsh";
> +  version = "1.4.3";
> +
> +  src = fetchurl {

fetchFromGitHub can be used here right?

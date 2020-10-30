From: "dsx" <dsx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add step-ca 0.15.5
Date: Fri, 30 Oct 2020 16:40:32 +0000
Message-ID: <102131.rc515230110@nixpkgs.nixlore.dev>
In-Reply-To: <102131.rc515163829@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev> <102131.rc515163829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131#discussion_r515230110
X-GitHub-Login: dsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/0.15.nix b/pkgs/tools/security/step-ca/0.15.nix
> @@ -0,0 +1,38 @@
> +{ lib, buildGoModule, buildGoPackage, fetchFromGitHub }:
> +let
> +  sha256 = "01y4wi6j1frfpd6ndwrxw4sr9rwhj8m96mvp76rnszzwgvlydgd4";
> +  vendorSha256 = "1is4rvga3anmzqqd1bmdw3014lxrvnm19jrfpyvmdqh7pc7cm4i5";
> +  version = "0.15.5";
> +in

Looking all over the file for places to update hashes and version tag is rather inconvenient. Unless it's a code style requirement for nixpkgs, I'd rather keep it this way.

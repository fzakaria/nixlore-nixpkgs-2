From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quintom-cursor-theme: init at 2019-10-24
Date: Sun, 30 May 2021 13:20:01 +0000
Message-ID: <124360.rc642075922@nixpkgs.nixlore.dev>
In-Reply-To: <124360.rc642073773@nixpkgs.nixlore.dev>
References: <124360@nixpkgs.nixlore.dev> <124360.rc642073773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124360#discussion_r642075922
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/quintom-cursor-theme/default.nix b/pkgs/data/icons/quintom-cursor-theme/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenvNoCC, fetchFromGitLab, lib }:
> +  stdenvNoCC.mkDerivation {

I have never heard of this tool before, thanks for bringing it to my attention since it wasn't mentioned in any of the docs about PRs or contributing to nixpkgs that I read. Formatting fixed.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Sun, 14 May 2023 12:29:47 +0000
Message-ID: <120472.rc1193138324@nixpkgs.nixlore.dev>
In-Reply-To: <120472.patch.bc87805d5587@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.patch.bc87805d5587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r1193138324
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omrdatasettools/default.nix b/pkgs/development/python-modules/omrdatasettools/default.nix
> @@ -66,7 +66,8 @@ buildPythonPackage rec {
>  
>    meta = with lib; {
>      description = "Collection of datasets used for Optical Music Recognition";
> -    homepage = "https://github.com/apacha/omr-datasets";
> +    homepage = "https://github.com/apacha/OMR-Datasets";
> +    changelog = "https://github.com/apacha/OMR-Datasets/blob/main/CHANGES.md";

Make it version specific.

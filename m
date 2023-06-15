From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondir: init at 0.2.3
Date: Thu, 15 Jun 2023 07:53:44 +0000
Message-ID: <236218.rc1230595146@nixpkgs.nixlore.dev>
In-Reply-To: <236218.patch.05d2db449848@nixpkgs.nixlore.dev>
References: <236218@nixpkgs.nixlore.dev> <236218.patch.05d2db449848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236218#discussion_r1230595146
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ondir/default.nix b/pkgs/tools/misc/ondir/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "ondir";
> +  version = "0.2.2";

Latest version, from 10 years ago is 0.2.3

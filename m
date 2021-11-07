From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.time-invariance-thesis-for-L: init
Date: Sun, 07 Nov 2021 19:18:36 +0000
Message-ID: <145000.rc744303336@nixpkgs.nixlore.dev>
In-Reply-To: <145000.r799574898@nixpkgs.nixlore.dev>
References: <145000@nixpkgs.nixlore.dev> <145000.r799574898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145000#discussion_r744303336
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/smpl/default.nix b/pkgs/development/coq-modules/smpl/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, mkCoqDerivation, coq, version ? null }:
> +with lib;
> +
> +mkCoqDerivation {
> +  pname = "smpl";
> +  owner = "uds-psl";
> +
> +  release."8.10".sha256 = "sha256-TUfTZKBgrSOT6piXRViHSGPE9NSj3bGx2XBIw6YCcEs=";

The tag is `v8.10.2`.

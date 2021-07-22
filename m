From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] override ap-normalize version with 0.1.0.1
Date: Thu, 22 Jul 2021 01:07:43 +0000
Message-ID: <130946.rc674439368@nixpkgs.nixlore.dev>
In-Reply-To: <130946.patch.3343fecc7423@nixpkgs.nixlore.dev>
References: <130946@nixpkgs.nixlore.dev> <130946.patch.3343fecc7423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130946#discussion_r674439368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/haskell/ap-normalize/default.nix b/pkgs/development/misc/haskell/ap-normalize/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +mkDerivation {
> +  pname = "ap-normalize";
> +  version = "0.1.0.1";
> +  src = fetchgit {
> +    url = "https://gitlab.com/lysxia/ap-normalize.git";
> +    sha256 = "0xfr00dy5qiisiwkhbmmisbv3zmfak5i8fx3b9ymxswxwvvbhjnc";
> +    rev = "ed521b63f02f1fe7d4e4ec5f8c5de2d4f76ab017";
> +    fetchSubmodules = true;

The repo contains no submodules.

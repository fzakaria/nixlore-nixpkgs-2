From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-dav: 0.20.0 -> 0.30.6
Date: Tue, 01 Dec 2020 00:43:42 +0000
Message-ID: <105519.rc532997895@nixpkgs.nixlore.dev>
In-Reply-To: <105519.patch.5fb387e91f22@nixpkgs.nixlore.dev>
References: <105519@nixpkgs.nixlore.dev> <105519.patch.5fb387e91f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105519#discussion_r532997895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "etebase";
> +  version = "0.31.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "etesync";
> +    repo = "etebase-py";
> +    rev = "950902a520417eaaf34d2c5e5e590ddb3c90358e";

Please use an upstream tag if available.

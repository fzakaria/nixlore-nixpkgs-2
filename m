From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicktype: use buildNpmPackage
Date: Sun, 10 Sep 2023 20:52:28 +0000
Message-ID: <254443.rc1320859424@nixpkgs.nixlore.dev>
In-Reply-To: <254443.patch.a4701fcf3e9c@nixpkgs.nixlore.dev>
References: <254443@nixpkgs.nixlore.dev> <254443.patch.a4701fcf3e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254443#discussion_r1320859424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quicktype/package.nix b/pkgs/by-name/qu/quicktype/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "quicktype";
> +  version = "23.0.75"; # version from https://npm.im/quicktype
> +
> +  src = fetchFromGitHub {
> +    owner = "quicktype";
> +    repo = "quicktype";
> +    rev = "9b570a73a896306778940c793c0037a38815304a"; # version not tagged

Can we ask upstream to start tagging releases?

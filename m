From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osqp: init at 0.6.0
Date: Fri, 24 Jul 2020 15:20:06 +0000
Message-ID: <93703.rc460120464@nixpkgs.nixlore.dev>
In-Reply-To: <93703.rc460117391@nixpkgs.nixlore.dev>
References: <93703@nixpkgs.nixlore.dev> <93703.rc460117391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93703#discussion_r460120464
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "osqp";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "oxfordcontrol";
> +    repo   = "osqp";
> +    rev    = "0baddd36bd57ec1cace0a52c6dd9663e8f16df0a";

Also, generally there's no need to add spaces before the equals signs here to align them.

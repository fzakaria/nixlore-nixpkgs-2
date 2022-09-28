From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagsuite: init at 1.80
Date: Wed, 28 Sep 2022 17:51:32 +0000
Message-ID: <188718.rc982703773@nixpkgs.nixlore.dev>
In-Reply-To: <188718.rc982453516@nixpkgs.nixlore.dev>
References: <188718@nixpkgs.nixlore.dev> <188718.rc982453516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188718#discussion_r982703773
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pagsuite/default.nix b/pkgs/applications/science/math/pagsuite/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pagsuite";
> +  version = "1.80";
> +
> +  src = fetchzip {
> +    url = "https://gitlab.com/kumm/${pname}/-/raw/master/releases/${pname}_${builtins.replaceStrings ["."] ["_"] version}.zip";

Done.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Tue, 27 Apr 2021 09:46:05 +0000
Message-ID: <119038.rc621048549@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#discussion_r621048549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/mkdeps.nix b/pkgs/applications/blockchains/bisq-desktop/mkdeps.nix
> @@ -0,0 +1,103 @@
> [...]
> +    done
> +
> +    echo "]"
> +  '';
> +
> +in
> +pkgs.stdenv.mkDerivation {
> +  name = "${pname}-deps-${version}.nix";

If we hardcode the version the deps need to be rebuild for every update even if they stay the same.

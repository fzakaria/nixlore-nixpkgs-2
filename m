From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.sel init at 0.4.0
Date: Fri, 11 Aug 2023 09:09:42 +0000
Message-ID: <247479.rc1291094743@nixpkgs.nixlore.dev>
In-Reply-To: <247479.patch.84d3fc750284@nixpkgs.nixlore.dev>
References: <247479@nixpkgs.nixlore.dev> <247479.patch.84d3fc750284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247479#discussion_r1291094743
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sel/default.nix b/pkgs/development/ocaml-modules/sel/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/gares/sel/releases/download/v${version}/sel-${version}.tbz";
> +    hash = "sha256-Sp0eSeKyFmMvOQrebqLKP+HbHQB0D0eAmEjDzxnFL1I=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    ppxlib

This one (`ppxlib`) need not be propagated, right?

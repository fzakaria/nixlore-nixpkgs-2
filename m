From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Tue, 22 Jun 2021 18:14:10 +0000
Message-ID: <103160.rc656468496@nixpkgs.nixlore.dev>
In-Reply-To: <103160.patch.91ce10471138@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev> <103160.patch.91ce10471138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#discussion_r656468496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "libjxl";
> +    repo = "libjxl";
> +    rev = "409efe027d6a4a4446b84abe8d7b2fa40409257d";
> +    sha256 = "1akb6yyp2h4h6mfcqd4bgr3ybcik5v5kdc1rxaqnyjs7fp2f6nvv";
> +    # There are various submodules in `third_party/`.
> +    fetchSubmodules = true;

Those should be probably devondered.

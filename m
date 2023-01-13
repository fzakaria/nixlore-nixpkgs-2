From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dlna-browser: Add new package
Date: Fri, 13 Jan 2023 12:52:51 +0000
Message-ID: <209769.rc1069405247@nixpkgs.nixlore.dev>
In-Reply-To: <209769.patch.268feffcaac9@nixpkgs.nixlore.dev>
References: <209769@nixpkgs.nixlore.dev> <209769.patch.268feffcaac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209769#discussion_r1069405247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    sparseCheckout = [
> +      "sh/tools/simple-dlna-browser"
> +    ];
> +    rev = "666e2c402723251ba19ce9d7c11b83b06c15a2c5";
> +    sha256 = "sha256-jwPAEgti5DrjNnNVW/61GGTP+QedGAjz9kPwYhMAdTk=";
> +  };
> +
> +  inherit (buildInputs);

Are those packages used at build time?

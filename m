From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mplfinance: init at 0.12.7a7
Date: Thu, 18 Mar 2021 13:44:20 +0000
Message-ID: <116728.rc596881922@nixpkgs.nixlore.dev>
In-Reply-To: <116728.rc596752056@nixpkgs.nixlore.dev>
References: <116728@nixpkgs.nixlore.dev> <116728.rc596752056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116728#discussion_r596881922
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplfinance/default.nix b/pkgs/development/python-modules/mplfinance/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-pATiprTELt8GrEkeKjILPfpdNDVoex5t+Mc+6Gg7cPY=";
> +  };
> +
> +  meta = with lib; {
> +    description =
> +      "Matplotlib utilities for the visualization, and visual analysis, of financial data";

`nixfmt` does it to reduce the line length.

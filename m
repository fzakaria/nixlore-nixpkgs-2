From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mplfinance: init at 0.12.7a7
Date: Sat, 20 Mar 2021 15:42:53 +0000
Message-ID: <116728.rc598126129@nixpkgs.nixlore.dev>
In-Reply-To: <116728.rc596916578@nixpkgs.nixlore.dev>
References: <116728@nixpkgs.nixlore.dev> <116728.rc596916578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116728#discussion_r598126129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplfinance/default.nix b/pkgs/development/python-modules/mplfinance/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      "Matplotlib utilities for the visualization, and visual analysis, of financial data";
> +    homepage = "http://github.com/matplotlib/mplfinance";
> +    license = [
> +      (licenses.free // {
> +        url = "https://github.com/matplotlib/mplfinance/blob/master/LICENSE";
> +      })
> +    ];
> +    mainainter = [ maintainers.ehmry ];

@ehmry I think you missed this one.

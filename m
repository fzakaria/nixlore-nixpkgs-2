From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-excel-table: init at 1.0.8
Date: Fri, 04 Jun 2021 19:03:12 +0000
Message-ID: <125718.rc645791134@nixpkgs.nixlore.dev>
In-Reply-To: <125718.patch.65adeb557368@nixpkgs.nixlore.dev>
References: <125718@nixpkgs.nixlore.dev> <125718.patch.65adeb557368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125718#discussion_r645791134
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-excel-table/default.nix b/pkgs/development/python-modules/sphinxcontrib-excel-table/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256:1q79byn3k3ribvwqafbpixwabjhymk46ns8ym0hxcn8vhf5nljzd";
> +  };
> +
> +  buildInputs = [ nose ];
> +
> +  propagatedBuildInputs = [ sphinx openpyxl ];

There are more [requirements](https://github.com/hackerain/sphinxcontrib-excel-table/blob/master/setup.py#L40-L44). Are those not needed?

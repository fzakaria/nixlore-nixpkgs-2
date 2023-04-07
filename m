From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camelot: init at 0.11.0
Date: Fri, 07 Apr 2023 11:27:37 +0000
Message-ID: <222708.rc1160640009@nixpkgs.nixlore.dev>
In-Reply-To: <222708.patch.b14591adf949@nixpkgs.nixlore.dev>
References: <222708@nixpkgs.nixlore.dev> <222708.patch.b14591adf949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222708#discussion_r1160640009
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/camelot/default.nix b/pkgs/development/python-modules/camelot/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    click
> +    pdfminer
> +    openpyxl
> +    pypdf
> +    opencv3
> +  ];
> +
> +  doCheck = false;

Why do we disable the tests?

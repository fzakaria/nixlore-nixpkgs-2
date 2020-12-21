From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 21 Dec 2020 19:31:37 +0000
Message-ID: <107268.rc546890173@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r546890173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +        rev = "2.0.3";
> +        sha256 = "0x686zm9fpyg5647fdgxnxgbwav99nc6ymh4bmkr2063yyda4kzc";
> +      })
> +  ];
> +
> +  unpackPhase = ''
> +    mkdir -p source/External/AvalonTools/avalon source/External/YAeHMOP/yaehmop source/External/FreeSASA/freesasa
> +    cp -r ${builtins.elemAt srcs 0}/* source

I don't really like this indexing by number. Wouldn't be an assigned variable easier to follow?

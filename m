From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ronin: init at 1.1.1
Date: Wed, 07 Apr 2021 08:14:54 +0000
Message-ID: <117860.rc608437767@nixpkgs.nixlore.dev>
In-Reply-To: <117860.rc606420570@nixpkgs.nixlore.dev>
References: <117860@nixpkgs.nixlore.dev> <117860.rc606420570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117860#discussion_r608437767
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ronin/default.nix b/pkgs/development/python-modules/ronin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "glob2"
> +    "ronin"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tliron/ronin/";
> +    description = "A straightforward but powerful build system based on Ninja and Python";
> +    license = licenses.asl20;

Nope.

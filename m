From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recordlinkage: init at 0.14
Date: Wed, 17 Aug 2022 14:47:52 +0000
Message-ID: <167081.rc948039883@nixpkgs.nixlore.dev>
In-Reply-To: <167081.rc843210433@nixpkgs.nixlore.dev>
References: <167081@nixpkgs.nixlore.dev> <167081.rc843210433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167081#discussion_r948039883
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/recordlinkage/default.nix b/pkgs/development/python-modules/recordlinkage/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    scikit-learn
> +    joblib
> +    networkx
> +    bottleneck
> +    numexpr
> +  ];
> +
> +  checkInputs = [ pytest ];

@SuperSandro2000 Yes, I added the comment on the fact it does not work.

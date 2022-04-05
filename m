From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recordlinkage: init at 0.14
Date: Tue, 05 Apr 2022 22:47:40 +0000
Message-ID: <167081.rc843321103@nixpkgs.nixlore.dev>
In-Reply-To: <167081.rc843210433@nixpkgs.nixlore.dev>
References: <167081@nixpkgs.nixlore.dev> <167081.rc843210433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167081#discussion_r843321103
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

I checked and it fails, reporting zero tests with no suggestive error message, alas.

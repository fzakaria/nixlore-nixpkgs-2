From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 17:01:56 +0000
Message-ID: <155108.rc800867331@nixpkgs.nixlore.dev>
In-Reply-To: <155108.rc800254392@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.rc800254392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800867331
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    # useing fetchurl or fetchFromGitHub doesn't include the manuals
> +    # due to .gitattributes files
> +    (fetchgit {
> +      url = "https://github.com/Xyce/Xyce.git";
> +      rev = "82f96bbe05bac5921cd6fa1e8bb6a2983a797bf8";
> +      sha256 = "sha256-sOHjQEo4FqlDseTtxFVdLa0SI/VAf2OkwQV7QSL7SNM=";
> +    })
> +    (fetchurl {

I will try with fetchFromGitHub again.

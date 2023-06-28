From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mashumaro: init at 3.8.1
Date: Wed, 28 Jun 2023 05:03:29 +0000
Message-ID: <240234.rc1244682327@nixpkgs.nixlore.dev>
In-Reply-To: <240234.patch.ce1d041f0c5b@nixpkgs.nixlore.dev>
References: <240234@nixpkgs.nixlore.dev> <240234.patch.ce1d041f0c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240234#discussion_r1244682327
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    tomli
> +  ];
> +
> +  pythonImportsCheck = [
> +    "mashumaro"
> +  ];
> +
> +  meta = with lib; {

Would you please add the changelog to the meta?

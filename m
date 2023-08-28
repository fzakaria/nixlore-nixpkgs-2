From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.apkit: init at unstable 2022-08-23
Date: Mon, 28 Aug 2023 13:25:07 +0000
Message-ID: <250942.rc1307423035@nixpkgs.nixlore.dev>
In-Reply-To: <250942.rc1307414208@nixpkgs.nixlore.dev>
References: <250942@nixpkgs.nixlore.dev> <250942.rc1307414208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250942#discussion_r1307423035
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apkit/default.nix b/pkgs/development/python-modules/apkit/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pythonImportsCheck = [ "apkit" ];
> +
> +  # This package has no tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Audio processing toolkit";
> +    homepage = "https://github.com/idiap/apkit";

> how did i get this notifications 3 days later

I just asked you for a review, that's why :)

Nice catch, fixed !

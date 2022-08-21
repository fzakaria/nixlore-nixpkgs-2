From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.tank-utility: init at 1.4.1
Date: Sun, 21 Aug 2022 14:56:08 +0000
Message-ID: <187753.rc950858889@nixpkgs.nixlore.dev>
In-Reply-To: <187753.patch.cf1f301a1e20@nixpkgs.nixlore.dev>
References: <187753@nixpkgs.nixlore.dev> <187753.patch.cf1f301a1e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187753#discussion_r950858889
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tank-utility/default.nix b/pkgs/development/python-modules/tank-utility/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "tank_utility"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Library for the Tank Utility API";
> +    homepage = "https://github.com/lazdavila/pescea";

That looks wrong.

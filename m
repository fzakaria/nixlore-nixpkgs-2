From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mysql-connector: Fix on darwin
Date: Tue, 20 Jul 2021 09:05:26 +0000
Message-ID: <130734.rc672943548@nixpkgs.nixlore.dev>
In-Reply-To: <130734.patch.6ce6aae6743f@nixpkgs.nixlore.dev>
References: <130734@nixpkgs.nixlore.dev> <130734.patch.6ce6aae6743f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130734#discussion_r672943548
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
> @@ -13,6 +13,17 @@ in buildPythonPackage rec {
>      sha256 = "1zb5wf65rnpbk0lw31i4piy0bq09hqa62gx7bh241zc5310zccc7";
>    };
>  
> +  patches = [
> +    # mysql-connector overrides MACOSX_DEPLOYMENT_TARGET to 11.

Is there an upstream issue we could link? If not, one should probably be created.

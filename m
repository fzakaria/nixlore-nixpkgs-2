From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.yq: update, repackage as library, fix tests
Date: Mon, 21 Sep 2020 18:09:36 +0000
Message-ID: <98282.rc492252409@nixpkgs.nixlore.dev>
In-Reply-To: <98282.rc492246479@nixpkgs.nixlore.dev>
References: <98282@nixpkgs.nixlore.dev> <98282.rc492246479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98282#discussion_r492252409
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
> @@ -12,28 +13,38 @@
> [...]
>  
> -  propagatedBuildInputs = [ pyyaml xmltodict jq argcomplete ];
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1gp9q5w1bjbw7wmba5hm8ippwvkind0p02n07fqa9jlqglhxhm46";
> +  };
> +
> +  patchPhase = ''

Updated.

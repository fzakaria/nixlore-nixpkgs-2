From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 09:00:22 +0000
Message-ID: <183099.rc937532446@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937156787@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937156787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937532446
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypemicro/default.nix b/pkgs/development/python-modules/pypemicro/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-HouDBlqfokKhbdWWDCfaUJrqIEC5f+sSnVmsrRseFmU=";
> +  };
> +
> +  pythonImportsCheck = [ "pypemicro" ];
> +

No. I don’t know how to run them (they are neither pytest nor unittest compatible). Also, they seem to require a device to be connected via USB.

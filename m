From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Wed, 01 Feb 2023 00:41:17 +0000
Message-ID: <212331.rc1092632225@nixpkgs.nixlore.dev>
In-Reply-To: <212331.rc1091851235@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.rc1091851235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1092632225
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  # case of no tests here
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "laszip" ];
> +
> +  meta = with lib; {
> +    description = "Unofficial bindings between Python and LASzip made using pybind11";
> +    homepage = "https://github.com/tmontaigu/laszip-python";

@SuperSandro2000 the upstream does not contain a license, so I'm not sure what it is.

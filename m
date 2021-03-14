From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.packageurl-python: init at 0.9.4
Date: Sun, 14 Mar 2021 18:46:54 +0000
Message-ID: <116325.rc593943646@nixpkgs.nixlore.dev>
In-Reply-To: <116325.rc593938939@nixpkgs.nixlore.dev>
References: <116325@nixpkgs.nixlore.dev> <116325.rc593938939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116325#discussion_r593943646
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.9.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mpvj8imsaqhrgfq1cxx16flc5201y78kqa7bh2i5zxsc29843mx";
> +  };
> +
> +  pythonImportsCheck = [ "packageurl" ];

> Loving it that people are giving conflicting information. Very helpful :-/

To be a bit more constructive: the previous time I submitted it I was told to include what I included if I was not able to run tests. I am not able to run the tests at this point.

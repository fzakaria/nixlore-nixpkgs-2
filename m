From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ndspy: 3.0.0 -> 4.0.0
Date: Thu, 17 Mar 2022 10:57:32 +0000
Message-ID: <164316.rc828995134@nixpkgs.nixlore.dev>
In-Reply-To: <164316.patch.69db43f107db@nixpkgs.nixlore.dev>
References: <164316@nixpkgs.nixlore.dev> <164316.patch.69db43f107db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164316#discussion_r828995134
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ndspy/default.nix b/pkgs/development/python-modules/ndspy/default.nix
> @@ -1,18 +1,22 @@
> [...]
> +    sha256 = "0x3sp10had1mq192m7kgjivvs8kpjagxjgj9d4z95dfjhzzbjh70";
>    };
>  
>    propagatedBuildInputs = [ crcmod ];
> -
> -  doCheck = false; # there are no tests
> -  pythonImportsCheck = [ "ndspy" ];
> +  checkInputs = [ pytest ];

Could you please check if `pytestCheckHook` could be used?

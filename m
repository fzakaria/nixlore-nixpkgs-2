From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awesomeversion: 21.10.1 -> 21.11.0
Date: Thu, 25 Nov 2021 07:59:39 +0000
Message-ID: <146681.rc756646767@nixpkgs.nixlore.dev>
In-Reply-To: <146681.rc753686464@nixpkgs.nixlore.dev>
References: <146681@nixpkgs.nixlore.dev> <146681.rc753686464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146681#discussion_r756646767
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awesomeversion/default.nix b/pkgs/development/python-modules/awesomeversion/default.nix
> @@ -8,27 +8,35 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace "main" ${version}
>    '';
>  
> -  propagatedBuildInputs = [ requests ];
> +  propagatedBuildInputs = [
> +    requests
> +  ];

Indeed, thanks for checking.

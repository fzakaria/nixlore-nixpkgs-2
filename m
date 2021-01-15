From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-mock: 3.3.1 -> 3.5.1
Date: Fri, 15 Jan 2021 09:12:22 +0000
Message-ID: <109430.rc558097050@nixpkgs.nixlore.dev>
In-Reply-To: <109430.rc558059956@nixpkgs.nixlore.dev>
References: <109430@nixpkgs.nixlore.dev> <109430.rc558059956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109430#discussion_r558097050
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-mock/default.nix b/pkgs/development/python-modules/pytest-mock/default.nix
> @@ -1,41 +1,33 @@
> [...]
> -  '';
> +  pythonImportsCheck = [ "pytest_mock" ];
>  
>    meta = with lib; {
> -    description = "Thin-wrapper around the mock package for easier use with py.test.";
> -    homepage    = "https://github.com/pytest-dev/pytest-mock";
> -    license     = licenses.mit;
> +    description = "Thin-wrapper around the mock package for easier use with py.test";

Thanks, updated.

From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opencv4 tests and blas provider
Date: Mon, 09 Jan 2023 01:30:53 +0000
Message-ID: <208351.rc1064237305@nixpkgs.nixlore.dev>
In-Reply-To: <208351.rc1064188594@nixpkgs.nixlore.dev>
References: <208351@nixpkgs.nixlore.dev> <208351.rc1064188594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208351#discussion_r1064237305
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -368,16 +386,23 @@ stdenv.mkDerivation {
> [...]
> +      };
>    } // lib.optionalAttrs enablePython { pythonPath = [ ]; };
>  
>    meta = with lib; {
>      description = "Open Computer Vision Library with more than 500 algorithms";
>      homepage = "https://opencv.org/";
>      license = with licenses; if enableUnfree then unfree else bsd3;
> -    maintainers = with maintainers; [ mdaiter basvandijk ];

He is not active anymore. In the nixpkgs and elsewhere over github, it seems. Last PR in nixpkgs in [2017](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Amdaiter+is%3Aclosed), no activity in his github profile over the last year. Personally, I think we better to not decieve ourselves and remove maintainers after some period (e.g. a year) of inactivity.

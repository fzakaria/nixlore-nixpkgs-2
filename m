From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opencv4 tests and blas provider
Date: Tue, 10 Jan 2023 03:52:57 +0000
Message-ID: <208351.rc1065310839@nixpkgs.nixlore.dev>
In-Reply-To: <208351.rc1064188594@nixpkgs.nixlore.dev>
References: <208351@nixpkgs.nixlore.dev> <208351.rc1064188594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208351#discussion_r1065310839
X-GitHub-Login: Artturin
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

added a comment about removing him to the commit msg so people don't think it was an accident

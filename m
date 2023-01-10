From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opencv4 tests and blas provider
Date: Tue, 10 Jan 2023 03:52:32 +0000
Message-ID: <208351.rc1065310691@nixpkgs.nixlore.dev>
In-Reply-To: <208351.patch.66efeba6775c@nixpkgs.nixlore.dev>
References: <208351@nixpkgs.nixlore.dev> <208351.patch.66efeba6775c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208351#discussion_r1065310691
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -93,6 +95,13 @@ let
> [...]
>    };
>  
> +  testDataSrc = fetchFromGitHub {
> +    owner = "opencv";
> +    repo = "opencv_extra";
> +    rev = version;
> +    sha256 = "sha256-6hAdJdaUgtRGQanQKuY/q6fcXWXFZ3K/oLbGxvksry0=";
> +  };

moved this here from tests.nix so people won't forget to update the sha when updating the version

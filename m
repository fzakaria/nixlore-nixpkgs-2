From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-learn-extra: init at 0.2.0
Date: Sat, 04 Sep 2021 08:24:55 +0000
Message-ID: <136634.rc702255534@nixpkgs.nixlore.dev>
In-Reply-To: <136634.rc702196728@nixpkgs.nixlore.dev>
References: <136634@nixpkgs.nixlore.dev> <136634.rc702196728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136634#discussion_r702255534
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn-extra/default.nix b/pkgs/development/python-modules/scikit-learn-extra/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pytestFlagsArray = [ "--pyargs sklearn_extra" ];
> +  disabledTestPaths = [
> +    "benchmarks"
> +    "examples"
> +    "doc"
> +  ];
> +  disabledTests = [
> +    "build"   # writes to home

Thanks for the suggestion! However, it turned out that this test also requires network connection. Clarified the comment about the test.

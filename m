From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycocotools: init at 2.0.2; python3Packages.seqeval: init at 1.2.2
Date: Thu, 22 Apr 2021 23:09:56 +0000
Message-ID: <120276.rc618808523@nixpkgs.nixlore.dev>
In-Reply-To: <120276.rc618807287@nixpkgs.nixlore.dev>
References: <120276@nixpkgs.nixlore.dev> <120276.rc618807287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120276#discussion_r618808523
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seqeval/default.nix b/pkgs/development/python-modules/seqeval/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  disabledTests = [
> +    # tests call perl script and get stuck in there
> +    "test_statistical_tests"
> +    "test_by_ground_truth"
> +  ];
> +
> +  pytestFlagsArray = [ "-vvvv" ];

Ah yeah.

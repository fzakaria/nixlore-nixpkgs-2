From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fireflyalgorithm: init at 0.3.2
Date: Sat, 10 Sep 2022 21:31:44 +0000
Message-ID: <190719.rc967705113@nixpkgs.nixlore.dev>
In-Reply-To: <190719.patch.3096877d3810@nixpkgs.nixlore.dev>
References: <190719@nixpkgs.nixlore.dev> <190719.patch.3096877d3810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190719#discussion_r967705113
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fireflyalgorithm/default.nix b/pkgs/development/python-modules/fireflyalgorithm/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "fireflyalgorithm"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Implementation of Firefly Algorithm in Python";

It would probably be useful to mention it's for combinatorial optimization, else it doesn't really mean anything to anyone not in the know.

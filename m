From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Sun, 03 Sep 2023 23:04:49 +0000
Message-ID: <250020.rc1314330410@nixpkgs.nixlore.dev>
In-Reply-To: <250020.rc1299602371@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.rc1299602371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1314330410
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan_1_xx/default.nix b/pkgs/development/tools/build-managers/conan_1_xx/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [
> +    "-n"
> +    "$NIX_BUILD_CORES"
> +  ];
> +
> +  doCheck = false;

@dotlambda, what do you think about the failed tests?

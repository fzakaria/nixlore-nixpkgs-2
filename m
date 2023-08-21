From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Mon, 21 Aug 2023 05:06:13 +0000
Message-ID: <250020.rc1299603033@nixpkgs.nixlore.dev>
In-Reply-To: <250020.r1586192183@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.r1586192183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1299603033
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan_1_xx/default.nix b/pkgs/development/tools/build-managers/conan_1_xx/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    pyyaml
> +    requests
> +    six
> +    tqdm
> +    urllib3
> +    # conan v1.xx requires old semver instead of node-semver
> +    (
> +      python3.pkgs.buildPythonPackage rec {

Please use `packageOverrides` instead.

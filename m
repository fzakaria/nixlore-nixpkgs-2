From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Fri, 21 Jan 2022 14:55:57 +0000
Message-ID: <156027.rc789726245@nixpkgs.nixlore.dev>
In-Reply-To: <156027.rc789515111@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev> <156027.rc789515111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#discussion_r789726245
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -98,34 +83,33 @@ in buildPythonPackage {
> [...]
> +  # But it seems not guaranteed that running the tests with pytest will even work, see
> +  # https://github.com/tensorflow/probability/blob/c2a10877feb2c4c06a4dc58281e69c37a11315b9/CONTRIBUTING.md?plain=1#L69
> +  # Ideally, tests would be run using Bazel. For now, lets's do a...
>  
>    # sanity check
>    checkPhase = ''
>      python -c 'import tensorflow_probability'
>    '';

Thanks, good to know! Implemented accordingly.

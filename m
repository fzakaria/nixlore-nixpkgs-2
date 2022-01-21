From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Fri, 21 Jan 2022 09:53:30 +0000
Message-ID: <156027.rc789511218@nixpkgs.nixlore.dev>
In-Reply-To: <156027.patch.38aba237ad5f@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev> <156027.patch.38aba237ad5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#discussion_r789511218
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -11,47 +10,33 @@
> [...]
> -  version = "0.8.0";
> +  version = "0.15.0";
>    pname = "tensorflow_probability";
>  
>    # first build all binaries and generate setup.py using bazel
>    bazel-wheel = buildBazelPackage {
> -    bazel = bazel_0_26;
> +    bazel = bazel;

[nitpick] you can probably remove this line given that it's the default

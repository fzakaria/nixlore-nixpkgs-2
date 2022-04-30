From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Sat, 30 Apr 2022 05:21:12 +0000
Message-ID: <170618.rc862303558@nixpkgs.nixlore.dev>
In-Reply-To: <170618.rc862107192@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.rc862107192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r862303558
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchPypi{
> +    pname = "skia_pathops";
> +    inherit version format;
> +    dist = "cp39";
> +    python = "cp39";
> +    abi = "cp39";
> +    platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
> +    sha256 = "GTKjh7FMlmH0pXjP10pxsBQ2rcxO89D1JrhbfT8o8qM=";

Yes, I prefer the second where the `sha256` property has been dropped and replaced with the `hash` property – I assume this is a new way of handling multiple kinds of hashes? Though I'm not sure if there are other considerations.

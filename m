From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Fri, 18 Aug 2023 16:47:29 +0000
Message-ID: <249947.rc1298659443@nixpkgs.nixlore.dev>
In-Reply-To: <249947.patch.d9ee3bc94f19@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev> <249947.patch.d9ee3bc94f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#discussion_r1298659443
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix
> @@ -3,36 +3,19 @@
> [...]
> +  version = "0.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "jbeder";
>      repo = "yaml-cpp";
> -    rev = "yaml-cpp-${version}";
> -    hash = "sha256-2tFWccifn0c2lU/U1WNg2FHrBohjx8CXMllPJCevaNk=";
> +    rev = version;

Please also drop the `rev-prefix = "yaml-cpp-"` down in `passthru.updateScript`.

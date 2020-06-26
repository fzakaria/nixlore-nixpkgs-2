From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: 19.03.11 -> 19.03.12
Date: Fri, 26 Jun 2020 06:07:09 +0000
Message-ID: <91545.rc445985212@nixpkgs.nixlore.dev>
In-Reply-To: <91545.patch.afc8bd6a7ba6@nixpkgs.nixlore.dev>
References: <91545@nixpkgs.nixlore.dev> <91545.patch.afc8bd6a7ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91545#discussion_r445985212
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -197,9 +197,9 @@ rec {
>    };
>  
>    docker_19_03 = makeOverridable dockerGen {
> -    version = "19.03.11";
> -    rev = "42e35e61f352e527082521280d5ea3761f0dee50";
> -    sha256 = "0q4l4z2bg269hj1dqaq02f84zgp3p8idw1cxczw383cjl0ra8xgq";
> +    version = "19.03.12";
> +    rev = "48a66213fe1747e8873f849862ff3fb981899fc6";

are we not using releases? https://github.com/docker/docker-ce/releases
```suggestion
    rev = "v${version}";
```
would also have to make it `rec`

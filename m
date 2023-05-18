From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osc-lib: unstable-2022-03-09 -> 2.8.0
Date: Thu, 18 May 2023 21:01:05 +0000
Message-ID: <232619.rc1198299556@nixpkgs.nixlore.dev>
In-Reply-To: <232619.patch.8b7547be8aa1@nixpkgs.nixlore.dev>
References: <232619@nixpkgs.nixlore.dev> <232619.patch.8b7547be8aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232619#discussion_r1198299556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
> @@ -14,17 +14,17 @@
> [...]
> +  version = "2.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "openstack";
>      repo = "osc-lib";
> -    rev = "65c73fd5030276e34f3d52c03ddb9d27cd8ec6f5";
> -    hash = "sha256-CLE9lrMMlvVrihe+N4wvIKe8t9IZ1TpHHVdn2dnvAOI=";
> +    rev = "db9cdc95ed96045ff47c02cf822b1ba90ffa67b0";

```suggestion
    rev = version;
```

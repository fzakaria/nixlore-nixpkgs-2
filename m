From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kops: 1.22.4 -> 1.23.0
Date: Wed, 23 Mar 2022 01:08:57 +0000
Message-ID: <165343.rc832752244@nixpkgs.nixlore.dev>
In-Reply-To: <165343.patch.8e51cb22e9ba@nixpkgs.nixlore.dev>
References: <165343@nixpkgs.nixlore.dev> <165343.patch.8e51cb22e9ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165343#discussion_r832752244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -69,4 +63,11 @@ rec {
> [...]
>    };
> +
> +  kops_1_23 = mkKops rec {
> +    version = "1.23.0";
> +    sha256 = "sha256-tiVNUaW0an6C8M9bxEX5pvB/W5IjZ/S24RdPikzm3bc=";
> +    rev = "v${version}";
> +  };
> +

```suggestion
```

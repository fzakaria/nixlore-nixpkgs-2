From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Mon, 11 Mar 2024 11:11:33 +0000
Message-ID: <194957.rc1519547957@nixpkgs.nixlore.dev>
In-Reply-To: <194957.patch.d676d20878f2@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev> <194957.patch.d676d20878f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#discussion_r1519547957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix b/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "frankmorgner";
> +    repo = "vsmartcard";
> +    rev = "8b4aa3e7bfe891d986237759576b5ebf0e4ed42b";
> +    sha256 = "sha256-o01ASvHa68++wrHPLYxd452kHM0EAYQuMX8sbGjvvsg=";
> +  };
> +
> +  sourceRoot = "source/pcsc-relay";

```suggestion
  sourceRoot = "${src.name}/pcsc-relay";
```

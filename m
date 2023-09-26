From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: init at 0.4.4
Date: Tue, 26 Sep 2023 06:23:57 +0000
Message-ID: <257357.rc1336679741@nixpkgs.nixlore.dev>
In-Reply-To: <257357.r1643417782@nixpkgs.nixlore.dev>
References: <257357@nixpkgs.nixlore.dev> <257357.r1643417782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257357#discussion_r1336679741
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slurm-cli/default.nix b/pkgs/tools/networking/slurm-cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "slurm";
> +  version = "0.4.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "mattthias";
> +    repo = "slurm";
> +    rev = "v${version}";

```suggestion
    rev = "upstream/${version}";
```

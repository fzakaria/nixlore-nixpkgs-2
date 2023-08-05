From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turso-cli: init at 0.79.0
Date: Sat, 05 Aug 2023 21:03:59 +0000
Message-ID: <247244.rc1285123043@nixpkgs.nixlore.dev>
In-Reply-To: <247244.patch.308ee3ada565@nixpkgs.nixlore.dev>
References: <247244@nixpkgs.nixlore.dev> <247244.patch.308ee3ada565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247244#discussion_r1285123043
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "turso-cli";
> +  version = "0.79.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tursodatabase";
> +    repo = "turso-cli";
> +    rev = "v${version}";
> +    hash = "sha256-+GU8yUdOfWbN/eKUFdYDXCVNVD+Klul1Q6PX6rDVeKw=";

```suggestion
    hash = "sha256-5ucStAFe3lZgnGMI0fRw1E4T60+9nglNbZnzrjRmRgk=";
```

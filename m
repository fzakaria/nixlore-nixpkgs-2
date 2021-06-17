From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-menu: init at unstable-2021-06-12
Date: Thu, 17 Jun 2021 12:32:12 +0000
Message-ID: <127164.rc653519649@nixpkgs.nixlore.dev>
In-Reply-To: <127164.patch.d3c232b4fff7@nixpkgs.nixlore.dev>
References: <127164@nixpkgs.nixlore.dev> <127164.patch.d3c232b4fff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127164#discussion_r653519649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-menu/default.nix b/pkgs/applications/misc/nwg-menu/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "nwg-piotr";
> +    repo = "nwg-menu";
> +    rev = "b0746e26514a047ed9c6b975a71b7263aa39bd56";
> +    hash = "sha256-rxyf3CfpfWnRAlIR/pl+s7LGAZbZjdtNWPPK7BecdhQ=";
> +  };
> +
> +  vendorSha256 = "${vendorHash}";
> +  vendorHash = "sha256-nN5iBleK12SKY9PBiDA+tM4B8FiVGZLXbtJM2+YrEfA=";

```suggestion
  vendorSha256 = "sha256-nN5iBleK12SKY9PBiDA+tM4B8FiVGZLXbtJM2+YrEfA=";
```

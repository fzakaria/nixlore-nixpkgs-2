From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conform: init at 0.1.0-alpha.25
Date: Wed, 01 Jun 2022 16:46:54 +0000
Message-ID: <175771.rc887023802@nixpkgs.nixlore.dev>
In-Reply-To: <175771.patch.5c871cdf838a@nixpkgs.nixlore.dev>
References: <175771@nixpkgs.nixlore.dev> <175771.patch.5c871cdf838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175771#discussion_r887023802
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/conform/default.nix b/pkgs/applications/version-management/git-and-tools/conform/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-Oigt7tAK4jhBQtfG1wdLHqi11NWu6uJn5fmuqTmR76E=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Policy enforcement for your pipelines.";

```suggestion
    description = "Policy enforcement for your pipelines";
```

contributing mandates no period at the end of description

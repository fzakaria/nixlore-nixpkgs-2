From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symfony-cli: init at 4.25.2
Date: Wed, 09 Jun 2021 13:13:55 +0000
Message-ID: <126356.rc648288490@nixpkgs.nixlore.dev>
In-Reply-To: <126356.patch.f1bbe0c2cacb@nixpkgs.nixlore.dev>
References: <126356@nixpkgs.nixlore.dev> <126356.patch.f1bbe0c2cacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126356#discussion_r648288490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "4.25.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/symfony/cli/releases/download/v${version}/symfony_linux_amd64";
> +    sha256 = "a1283c109e0596033ab9f235731479f8cdbc53014948a9ba04220f2dc58d63a6";
> +  };
> +
> +  phases = [ "installPhase" ];

```suggestion
  dontBuild = true;
```

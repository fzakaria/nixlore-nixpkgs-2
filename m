From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Mon, 21 Aug 2023 09:00:32 +0000
Message-ID: <236916.rc1299826653@nixpkgs.nixlore.dev>
In-Reply-To: <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1299826653
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rich
> +    shellingham
> +    strawberry-graphql
> +    typer
> +    typing-extensions
> +  ];
> +  meta = with lib; {
> +    description = "Dagger is a programmable CI/CD engine that runs your pipelines in containers.";

```suggestion
    description = "Dagger is a programmable CI/CD engine that runs your pipelines in containers";
```
please remove the trailing period.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description

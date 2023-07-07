From: "rayanpiro" <rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Fri, 07 Jul 2023 09:57:32 +0000
Message-ID: <236916.rc1255576258@nixpkgs.nixlore.dev>
In-Reply-To: <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1255576258
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    strawberry-graphql
> +    typer
> +    typing-extensions
> +  ];
> +  meta = with lib; {
> +    description = "Dagger is a programmable CI/CD engine that runs your pipelines in containers.";
> +    homepage = "https://github.com/dagger/dagger";
> +    changelog = "https://github.com/dagger/dagger/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/dagger/dagger/releases/tag/v${version}";
```

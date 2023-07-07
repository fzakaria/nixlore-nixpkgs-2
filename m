From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Fri, 07 Jul 2023 20:54:48 +0000
Message-ID: <236916.rc1256462380@nixpkgs.nixlore.dev>
In-Reply-To: <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1256462380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +  meta = with lib; {
> +    description = "Dagger is a programmable CI/CD engine that runs your pipelines in containers.";
> +    homepage = "https://github.com/dagger/dagger";
> +    changelog = "https://github.com/dagger/dagger/releases/tag/v${version}";
> +    license = licenses.asl20 ;
> +    # Just commented until I got into maintainers-list.
> +    # maintainers = with maintainers; [ rayanpiro ];

```suggestion
    maintainers = with maintainers; [ rayanpiro ];
```
this is immediate with this PR

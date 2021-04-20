From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Tue, 20 Apr 2021 18:18:31 +0000
Message-ID: <119966.rc616932657@nixpkgs.nixlore.dev>
In-Reply-To: <119966.patch.5044f8d84b2b@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.patch.5044f8d84b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r616932657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -63,6 +63,11 @@
>        });
>  
>        checks.x86_64-linux.tarball = jobs.tarball;
> +      devShell = {
> +          x86_64-linux = import ./shell.nix { system = "x86_64-linux"; };
> +          x86_64-darwin = import ./shell.nix { system = "x86_64-darwin"; };
> +          aarch64-linux = import ./shell.nix { system = "aarch64-linux"; };

```suggestion
        x86_64-linux = import ./shell.nix { system = "x86_64-linux"; };
        x86_64-darwin = import ./shell.nix { system = "x86_64-darwin"; };
        aarch64-linux = import ./shell.nix { system = "aarch64-linux"; };
```

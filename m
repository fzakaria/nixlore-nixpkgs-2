From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea-actions-runner: 0.1.8 -> 0.2.3
Date: Sun, 16 Jul 2023 20:53:26 +0000
Message-ID: <243539.rc1264745855@nixpkgs.nixlore.dev>
In-Reply-To: <243539.patch.1c5c4ae3dc20@nixpkgs.nixlore.dev>
References: <243539@nixpkgs.nixlore.dev> <243539.patch.1c5c4ae3dc20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243539#discussion_r1264745855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
> @@ -1,28 +1,35 @@
> [...]
> -  vendorHash = "sha256-Ik4n1oB6MWE2djcM5CdDhJKx4IJsZu7eJr5St+T67B4=";
> +  vendorHash = "sha256-VS1CIxV0e01h5L1UA4p8R1Z28yLOEZTMxS+gbEaJwKs=";
>  
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=${version}"
> +    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=v${version}"

```suggestion
    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=${src.rev}"
```

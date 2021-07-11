From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: improvements
Date: Sun, 11 Jul 2021 16:32:29 +0000
Message-ID: <129935.rc667505862@nixpkgs.nixlore.dev>
In-Reply-To: <129935.patch.8c6d56dddbfd@nixpkgs.nixlore.dev>
References: <129935@nixpkgs.nixlore.dev> <129935.patch.8c6d56dddbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129935#discussion_r667505862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/infracost/default.nix b/pkgs/tools/misc/infracost/default.nix
> @@ -10,16 +10,57 @@ buildGoModule rec {
> [...]
> +    longDescription = ''
> +      Infracost shows hourly and monthly cost estimates for a Terraform project.
> +      This helps developers, DevOps et al. quickly see the cost breakdown and
> +      compare different deployment options upfront.
> +    '';
>      license = [ licenses.asl20 ];
> -    maintainers = [ maintainers.davegallant ];
> +    maintainers = [ maintainers.davegallant jk ];

```suggestion
    maintainers = with maintainers; [ davegallant jk ];
```

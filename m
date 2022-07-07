From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tgswitch: 0.5.389 -> 0.6.0
Date: Thu, 07 Jul 2022 14:33:56 +0000
Message-ID: <179718.rc915948352@nixpkgs.nixlore.dev>
In-Reply-To: <179718.patch.74dde80a5434@nixpkgs.nixlore.dev>
References: <179718@nixpkgs.nixlore.dev> <179718.patch.74dde80a5434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179718#discussion_r915948352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tgswitch/default.nix b/pkgs/applications/networking/cluster/tgswitch/default.nix
> @@ -1,26 +1,27 @@
> [...]
>    # 2. Operation on `/var/empty` not permitted on macOS
> -  doCheck= false;
> +  doCheck = false;
>  
>    meta = with lib; {
> -    description = "A command line tool to switch between different versions of terragrunt";
> +    description =
> +      "A command line tool to switch between different versions of terragrunt";

```suggestion
    description = "Command line tool to switch between different versions of terragrunt";
```

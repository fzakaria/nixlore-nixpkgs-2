From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: add package option
Date: Thu, 27 Jul 2023 11:23:35 +0000
Message-ID: <245593.rc1276141596@nixpkgs.nixlore.dev>
In-Reply-To: <245593.patch.02f0dc8cfff4@nixpkgs.nixlore.dev>
References: <245593@nixpkgs.nixlore.dev> <245593.patch.02f0dc8cfff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245593#discussion_r1276141596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -8,6 +8,8 @@ in {
>    options.services.grocy = {
>      enable = mkEnableOption (lib.mdDoc "grocy");
>  
> +    package = mkPackageOption pkgs "grocy" { };

```suggestion
    package = mkPackageOptionMD pkgs "grocy" { };
```

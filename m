From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubecfg: add -s, -w and version to ldflags
Date: Wed, 20 Oct 2021 08:57:12 +0000
Message-ID: <142320.rc732557939@nixpkgs.nixlore.dev>
In-Reply-To: <142320.patch.12ec5a1f4eb8@nixpkgs.nixlore.dev>
References: <142320@nixpkgs.nixlore.dev> <142320.patch.12ec5a1f4eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142320#discussion_r732557939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
> @@ -15,6 +15,8 @@ buildGoPackage {
>  
>    goPackagePath = "github.com/bitnami/kubecfg";
>  
> +  ldflags = [ "-X main.version=v${version}" ];

```suggestion
  ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trilium: 0.51.2 -> 0.53.2 + update script
Date: Tue, 02 Aug 2022 12:00:35 +0000
Message-ID: <177484.rc935489282@nixpkgs.nixlore.dev>
In-Reply-To: <177484.patch.01abc59fc5aa@nixpkgs.nixlore.dev>
References: <177484@nixpkgs.nixlore.dev> <177484.patch.01abc59fc5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177484#discussion_r935489282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
> @@ -1,17 +1,9 @@
> [...]
> -    desktopName = "Trilium Notes";
> -    categories = [ "Office" ];
> -  };
> +  description = "Hierarchical note taking application with focus on building large personal knowledge bases";
>  
> -  meta = with lib; {
> +  metaCommon = with lib; {
>      inherit description;

```suggestion
    description = "Hierarchical note taking application with focus on building large personal knowledge bases";
```

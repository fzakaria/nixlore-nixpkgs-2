From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Fri, 11 Mar 2022 14:08:40 +0000
Message-ID: <163522.rc824744504@nixpkgs.nixlore.dev>
In-Reply-To: <163522.patch.5e06fb887974@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev> <163522.patch.5e06fb887974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#discussion_r824744504
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -2,18 +2,18 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "2.2.5";
> -  commit = "8f981ccfcf942a9eb00bc466649f8499ba0455f5";
> -  tag = "v${version}";
> +  version = "2.3.0";

```suggestion
  version = "2.3.1";
```

From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.2 -> 3.9.0
Date: Sat, 21 May 2022 03:02:49 +0000
Message-ID: <173533.rc878634277@nixpkgs.nixlore.dev>
In-Reply-To: <173533.patch.d3d1ddd8dac8@nixpkgs.nixlore.dev>
References: <173533@nixpkgs.nixlore.dev> <173533.patch.d3d1ddd8dac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173533#discussion_r878634277
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "kubernetes-helm";
> -  version = "3.8.2";
> +  version = "3.9.0";
>    gitCommit = "6e3701edea09e5d55a8ca2aae03a68917630e91b";

```suggestion
  gitCommit = "7ceeda6c585217a19a1131663d8cd1f7d641b2a7";
```

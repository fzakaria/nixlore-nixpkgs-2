From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm: 3.7.2 ->3.8.0
Date: Wed, 26 Jan 2022 09:00:53 +0000
Message-ID: <156736.rc792426527@nixpkgs.nixlore.dev>
In-Reply-To: <156736.patch.1f5891a700b1@nixpkgs.nixlore.dev>
References: <156736@nixpkgs.nixlore.dev> <156736.patch.1f5891a700b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156736#discussion_r792426527
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -1,23 +1,24 @@
> [...]
> +{ lib, buildGo117Module, fetchFromGitHub, installShellFiles }:
>  
> -buildGoModule rec {
> +buildGo117Module rec {
>    pname = "helm";
> -  version = "3.7.2";
> +  version = "3.8.0";
>    gitCommit = "663a896f4a815053445eec4153677ddc24a0a361";

```suggestion
  gitCommit = "d14138609b01886f544b2025f5000351c9eb092e";
```

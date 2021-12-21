From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm: 3.7.1 -> 3.7.2
Date: Tue, 21 Dec 2021 00:36:58 +0000
Message-ID: <151477.rc772751503@nixpkgs.nixlore.dev>
In-Reply-To: <151477.patch.1141cc71b2e5@nixpkgs.nixlore.dev>
References: <151477@nixpkgs.nixlore.dev> <151477.patch.1141cc71b2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151477#discussion_r772751503
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "helm";
> -  version = "3.7.1";
> +  version = "3.7.2";
>    gitCommit = "1d11fcb5d3f3bf00dbe6fe31b8412839a96b3dc4";

```suggestion
  gitCommit = "663a896f4a815053445eec4153677ddc24a0a361";
```

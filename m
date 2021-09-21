From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd: add updateScript
Date: Tue, 21 Sep 2021 18:54:06 +0000
Message-ID: <138776.rc713331947@nixpkgs.nixlore.dev>
In-Reply-To: <138776.patch.36aac6338762@nixpkgs.nixlore.dev>
References: <138776@nixpkgs.nixlore.dev> <138776.patch.36aac6338762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138776#discussion_r713331947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -1,25 +1,26 @@
>  { lib, buildGoModule, fetchFromGitHub, fetchzip, installShellFiles }:
>  
>  let
> -  version = "0.17.2";
> +  pkgVersion = "0.17.2";

```suggestion
  version = "0.17.2";
```
Renaming the others should be fine I guess.

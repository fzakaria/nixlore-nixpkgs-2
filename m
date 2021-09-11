From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cni-plugin-flannel: init at 20210910
Date: Sat, 11 Sep 2021 19:56:37 +0000
Message-ID: <137412.rc706663037@nixpkgs.nixlore.dev>
In-Reply-To: <137412.patch.8d589ee914ce@nixpkgs.nixlore.dev>
References: <137412@nixpkgs.nixlore.dev> <137412.patch.8d589ee914ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137412#discussion_r706663037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cni/plugin-flannel.nix b/pkgs/applications/networking/cluster/cni/plugin-flannel.nix
> @@ -0,0 +1,29 @@
> +{ lib, pkgs, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule {
> +  pname = "cni-plugin-flannel";
> +  version = "20210910";

```suggestion
  version = "unstable-2021-09-10";
```

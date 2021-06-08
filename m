From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubebuilder: init at 3.0.1
Date: Tue, 08 Jun 2021 15:10:24 +0000
Message-ID: <125242.rc647538819@nixpkgs.nixlore.dev>
In-Reply-To: <125242.patch.08ae5f5caf18@nixpkgs.nixlore.dev>
References: <125242@nixpkgs.nixlore.dev> <125242.patch.08ae5f5caf18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125242#discussion_r647538819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubebuilder/default.nix b/pkgs/applications/networking/cluster/kubebuilder/default.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, makeWrapper
> +, git
> +, go ? false }:

```suggestion
, go
}:
```

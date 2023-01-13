From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] eks-node-viewer: init at 0.2.0
Date: Fri, 13 Jan 2023 16:04:06 +0000
Message-ID: <210510.rc1069635684@nixpkgs.nixlore.dev>
In-Reply-To: <210510.patch.d52fbe60ff18@nixpkgs.nixlore.dev>
References: <210510@nixpkgs.nixlore.dev> <210510.patch.d52fbe60ff18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210510#discussion_r1069635684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "eks-node-viewer";
> +  version = "6a915ff6c89b00d5e8ff90e3fe0ce65dd12eca17";

Please move the hash to rev a d apply the following

```suggestion
  version = "2022-12-10";
```

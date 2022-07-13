From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.9.0 -> 3.9.1
Date: Wed, 13 Jul 2022 18:32:03 +0000
Message-ID: <181381.rc920386805@nixpkgs.nixlore.dev>
In-Reply-To: <181381.patch.ff1f859bf310@nixpkgs.nixlore.dev>
References: <181381@nixpkgs.nixlore.dev> <181381.patch.ff1f859bf310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181381#discussion_r920386805
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "kubernetes-helm";
> -  version = "3.9.0";
> +  version = "3.9.1";
>    gitCommit = "7ceeda6c585217a19a1131663d8cd1f7d641b2a7";

whoops, always forget to change this. 1sec.

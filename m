From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.1 -> 3.8.2
Date: Thu, 14 Apr 2022 15:20:44 +0000
Message-ID: <168515.rc850554154@nixpkgs.nixlore.dev>
In-Reply-To: <168515.rc850130602@nixpkgs.nixlore.dev>
References: <168515@nixpkgs.nixlore.dev> <168515.rc850130602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168515#discussion_r850554154
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "helm";
> -  version = "3.8.1";
> +  version = "3.8.2";
>    gitCommit = "5cb9af4b1b271d11d7a97a71df3ac337dd94ad37";

Thanks for catching that :) I've just updated.

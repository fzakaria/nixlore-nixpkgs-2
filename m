From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.7.0 -> 3.7.1
Date: Wed, 03 Nov 2021 16:55:15 +0000
Message-ID: <144277.rc742147466@nixpkgs.nixlore.dev>
In-Reply-To: <144277.rc741756499@nixpkgs.nixlore.dev>
References: <144277@nixpkgs.nixlore.dev> <144277.rc741756499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144277#discussion_r742147466
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "helm";
> -  version = "3.7.0";
> +  version = "3.7.1";
>    gitCommit = "eeac83883cb4014fe60267ec6373570374ce770b";

Thanks. I'll squash this. Not sure why nixpkgs-update didn't do it...

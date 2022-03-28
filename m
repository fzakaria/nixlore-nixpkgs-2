From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Mon, 28 Mar 2022 10:33:41 +0000
Message-ID: <147388.rc836284313@nixpkgs.nixlore.dev>
In-Reply-To: <147388.patch.ed6c2f9d8489@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.patch.ed6c2f9d8489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r836284313
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24557,6 +24557,10 @@ with pkgs;
>  
>    argocd = callPackage ../applications/networking/cluster/argocd { };
>  
> +  argocd-autopilot = callPackage ../applications/networking/cluster/argocd-autopilot {
> +    buildGoModule = buildGo117Module;

Isn't this the default already 🤔 ?

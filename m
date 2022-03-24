From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.3.1 -> 2.3.2
Date: Thu, 24 Mar 2022 22:00:39 +0000
Message-ID: <165581.rc834766951@nixpkgs.nixlore.dev>
In-Reply-To: <165581.patch.b700d35ce0e0@nixpkgs.nixlore.dev>
References: <165581@nixpkgs.nixlore.dev> <165581.patch.b700d35ce0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165581#discussion_r834766951
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "argocd";
> -  version = "2.3.1";
> +  version = "2.3.2";
>    tag = "v${version}";
>    # Update commit to match the tag above

Thanks for the work bot, but I need to manually change the commit reference for now.

So I'm closing this.

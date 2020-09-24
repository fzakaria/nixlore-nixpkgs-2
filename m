From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.8.1 -> 3.8.2
Date: Thu, 24 Sep 2020 08:07:40 +0000
Message-ID: <98613.rc494119520@nixpkgs.nixlore.dev>
In-Reply-To: <98613.patch.40c129565ce3@nixpkgs.nixlore.dev>
References: <98613@nixpkgs.nixlore.dev> <98613.patch.40c129565ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98613#discussion_r494119520
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -2,8 +2,8 @@
>  
>  buildGoModule rec {
>    pname = "kustomize";
> -  version = "3.8.1";
> -  # rev is the 3.8.1 commit, mainly for kustomize version command output
> +  version = "3.8.2";
> +  # rev is the 3.8.2 commit, mainly for kustomize version command output
>    rev = "6a50372dd5686df22750b0c729adaf369fbf193c";

We should remove this as this is gonna be wrong updated by @r-ryantm :sweat_smile:

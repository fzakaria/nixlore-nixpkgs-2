From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 3.10.0 -> 4.0.0
Date: Mon, 15 Feb 2021 08:58:10 +0000
Message-ID: <113075.rc576031184@nixpkgs.nixlore.dev>
In-Reply-To: <113075.patch.767d8e975aa2@nixpkgs.nixlore.dev>
References: <113075@nixpkgs.nixlore.dev> <113075.patch.767d8e975aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113075#discussion_r576031184
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "kustomize";
> -  version = "3.10.0";
> +  version = "4.0.0";

Looks like we're already at 4.0.1: https://github.com/kubernetes-sigs/kustomize/releases/tag/kustomize%2Fv4.0.1

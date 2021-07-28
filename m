From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: enable passthru tests
Date: Wed, 28 Jul 2021 11:14:09 +0000
Message-ID: <131694.rc678205021@nixpkgs.nixlore.dev>
In-Reply-To: <131694.patch.b9acd426df4b@nixpkgs.nixlore.dev>
References: <131694@nixpkgs.nixlore.dev> <131694.patch.b9acd426df4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131694#discussion_r678205021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -66,8 +67,8 @@ stdenv.mkDerivation rec {
>      install -D build/pause/linux/pause -t $pause/bin
>      installManPage docs/man/man1/*.[1-9]
>  
> -    # Unfortunately, kube-addons-main.sh only looks for the lib file in either the current working dir
> -    # or in /opt. We have to patch this for now.
> +    # Unfortunately, kube-addons-main.sh only looks for the lib file in either the
> +    # current working dir or in /opt. We have to patch this for now.

We do not enforce outdated line lengths.

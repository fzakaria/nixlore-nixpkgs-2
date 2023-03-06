From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Mon, 06 Mar 2023 12:10:40 +0000
Message-ID: <219825.rc1126331197@nixpkgs.nixlore.dev>
In-Reply-To: <219825.patch.928447d274f6@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev> <219825.patch.928447d274f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#discussion_r1126331197
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -15,15 +15,20 @@ let
> [...]
>      owner = "k3d-io";
>      repo = "k3d";
>      rev = "v${version}";
> -    sha256 = "sha256-3J25Aj/otKDCWJ+YqAsoJogU2vckZMy7fsS8XR2EMgE=";
> +    sha256 = "sha256-AweoDdw1ZktRofQZgBfzsvwuA8lVS8SDbctk5HrUAyg=";
>    };
> -  vendorSha256 = null;
> +  # the committed vendor dir is out of sync

maybe not? might just be the docker/cli go workspaces bit fighting with vendored deps

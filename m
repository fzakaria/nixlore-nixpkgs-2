From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Fri, 17 Mar 2023 11:48:33 +0000
Message-ID: <219825.rc1140132503@nixpkgs.nixlore.dev>
In-Reply-To: <219825.rc1126331197@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev> <219825.rc1126331197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#discussion_r1140132503
X-GitHub-Login: superherointj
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

Saw your issue upstream. Why not make it a PR to upstream (as you seem to know the solution)?
If you propose a PR, fetchpatch is a possible. On upgrades, patches are usually removed. (Likely won't be forgotten.)
I have no preference of which path you take. I just want to resolve this issue to proceed.

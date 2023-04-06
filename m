From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Thu, 06 Apr 2023 07:45:40 +0000
Message-ID: <219825.rc1159408939@nixpkgs.nixlore.dev>
In-Reply-To: <219825.rc1126331197@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev> <219825.rc1126331197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#discussion_r1159408939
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

There are a couple solutions and I'd rather get some feedback on what fix to implement first. Rather than wasting time on an approach and having to change it.

TBH upstream golang team should have thought about this more when implementing workspaces

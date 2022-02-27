From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: update script fixed
Date: Sun, 27 Feb 2022 15:57:26 +0000
Message-ID: <161906.rc815458707@nixpkgs.nixlore.dev>
In-Reply-To: <161906.rc815387272@nixpkgs.nixlore.dev>
References: <161906@nixpkgs.nixlore.dev> <161906.rc815387272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161906#discussion_r815458707
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update.sh b/pkgs/applications/networking/cluster/k3s/update.sh
> @@ -62,3 +73,36 @@ setKV k3sRootSha256 ${K3S_ROOT_SHA256}
> [...]
> +setKV containerdVersion ${CONTAINERD_VERSION}
> +setKV containerdSha256 ${CONTAINERD_SHA256}
> +
> +setKV criCtlVersion ${CRI_CTL_VERSION}
> +
> +setKV k3sServerVendorSha256 "0000000000000000000000000000000000000000000000000000"
> +
> +cd ../../../../../

Done

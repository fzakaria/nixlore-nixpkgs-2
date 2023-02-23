From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_24: 1.24.4+k3s1 -> 1.24.10+k3s1
Date: Thu, 23 Feb 2023 13:37:04 +0000
Message-ID: <217680.rc1115706472@nixpkgs.nixlore.dev>
In-Reply-To: <217680.rc1114832463@nixpkgs.nixlore.dev>
References: <217680@nixpkgs.nixlore.dev> <217680.rc1114832463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217680#discussion_r1115706472
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_24/default.nix b/pkgs/applications/networking/cluster/k3s/1_24/default.nix
> @@ -47,31 +47,33 @@
> [...]
> -  containerdSha256 = "09bj4ghwbsj9whkv1d5icqs52k64m449j8b73dmak2wz62fbzbvp";
> +  # https://github.com/k3s-io/k3s/blob/v1.24.10%2Bk3s1/go.mod#L10
> +  containerdVersion = "1.5.16-k3s1";
> +  containerdSha256 = "sha256-dxC44qE1A20Hd2j77Ir9Sla8xncttswWIuGGM/5FWi8=";
>  
>    # run `grep github.com/kubernetes-sigs/cri-tools go.mod | head -n1 | awk '{print $4}'` in the k3s repo at the tag
> -  criCtlVersion = "1.24.0-k3s1";
> +  # https://github.com/k3s-io/k3s/blob/v1.24.10%2Bk3s1/go.mod#L19

Also notice on comment, line was L18 instead of L19. (Please correct that too.)

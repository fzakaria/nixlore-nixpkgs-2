From: "zbioe" <zbioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Wed, 17 Nov 2021 22:56:06 +0000
Message-ID: <145166.rc751708540@nixpkgs.nixlore.dev>
In-Reply-To: <145166.rc751644679@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.rc751644679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r751708540
X-GitHub-Login: zbioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
> @@ -1,19 +1,39 @@
> [...]
> +, fetchFromGitHub
> +, buildGoModule
> +, coredns
> +, isFull ? true
> +, enableGateway ? false
> +, pname ? "kuma"
> +, version ? "1.3.1"
> +, components ? ["kumactl"]

I just moved it to inside struct. Thank's for advice

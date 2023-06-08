From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 08 Jun 2023 08:34:45 +0000
Message-ID: <235024.rc1222650779@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1222628730@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1222628730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1222650779
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +, cudaPackages_10_2
> +, cudaPackages_11_8
> +, cudaPackages_12
> +, fmt
> +, git
> +, jsoncpp
> +, libevent
> +, libyamlcpp

More specifically it is an alias for `yaml-cpp` and ofborg evaluates without enabling aliases.

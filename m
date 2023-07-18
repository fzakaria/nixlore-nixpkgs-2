From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 01:20:37 +0000
Message-ID: <235024.rc1266068340@nixpkgs.nixlore.dev>
In-Reply-To: <235024.patch.1cdc3752a5f0@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.patch.1cdc3752a5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266068340
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +, fmt_9
> +, git
> +, jsoncpp
> +, libevent
> +, plog
> +, python3
> +, tclap_1_4
> +, yaml-cpp

nit: alphabetize

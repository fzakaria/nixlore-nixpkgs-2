From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 02:18:58 +0000
Message-ID: <235024.rc1266102408@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266068340@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266068340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266102408
X-GitHub-Login: de11n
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

I believe it is already alphabetized? I was under the impression that `lib`, `callPackage` and a few others were special cased to always be at the beginning.

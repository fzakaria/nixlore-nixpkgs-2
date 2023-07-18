From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 02:23:27 +0000
Message-ID: <235024.rc1266104654@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266068340@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266068340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266104654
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

ah I see... we don't have an established style guide for this unfortunately. I often see `lib` and `stdenv` special cased, but the details are not worth bike shedding here

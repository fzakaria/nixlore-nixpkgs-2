From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: unstable-2020-08-24 -> 11.0
Date: Fri, 06 Nov 2020 21:49:37 +0000
Message-ID: <102943.rc519022649@nixpkgs.nixlore.dev>
In-Reply-To: <102943.rc518817360@nixpkgs.nixlore.dev>
References: <102943@nixpkgs.nixlore.dev> <102943.rc518817360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102943#discussion_r519022649
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -1,33 +1,39 @@
> [...]
> +, autoconf
> +, gperf
> +, flex
> +, bison
> +, readline
> +, ncurses
> +, bzip2
> +, zlib

Addressed in 589d7bc98866e9ef4c9ed413a2d07ff5c484ab51

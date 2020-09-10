From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: cleanup & test
Date: Thu, 10 Sep 2020 00:41:27 +0000
Message-ID: <97613.rc485996780@nixpkgs.nixlore.dev>
In-Reply-To: <97613.patch.ba886f7b1a7f@nixpkgs.nixlore.dev>
References: <97613@nixpkgs.nixlore.dev> <97613.patch.ba886f7b1a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97613#discussion_r485996780
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -13,13 +23,6 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-sT9j/0Q2FD5MOGpH/quMGvAuM7t7QavRHKD9lX7Elfs=";
>    };
>  
> -  enableParallelBuilding = true;

Why is this redundant?

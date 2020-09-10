From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: cleanup & test
Date: Thu, 10 Sep 2020 00:54:35 +0000
Message-ID: <97613.rc486000250@nixpkgs.nixlore.dev>
In-Reply-To: <97613.rc485996780@nixpkgs.nixlore.dev>
References: <97613@nixpkgs.nixlore.dev> <97613.rc485996780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97613#discussion_r486000250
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

This is not a cmake build, so parallel building is not enabled by default.

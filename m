From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Sun, 20 Mar 2022 21:16:58 +0000
Message-ID: <165020.rc830674365@nixpkgs.nixlore.dev>
In-Reply-To: <165020.patch.73d4e5feb157@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev> <165020.patch.73d4e5feb157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#discussion_r830674365
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -98,20 +98,14 @@ rec {
> [...]
>    mips-linux-gnu                = { config = "mips-linux-gnu";                } // platforms.gcc_mips32r2_o32;
>    mipsel-linux-gnu              = { config = "mipsel-linux-gnu";              } // platforms.gcc_mips32r2_o32;
> -  mipsisa32r6-linux-gnu         = { config = "mipsisa32r6-linux-gnu";         } // platforms.gcc_mips32r6_o32;
> -  mipsisa32r6el-linux-gnu       = { config = "mipsisa32r6el-linux-gnu";       } // platforms.gcc_mips32r6_o32;
>  
>    # require 64bit chip (for more registers, 64-bit floating point, 64-bit "long long") but use 32bit pointers
>    mips64-linux-gnuabin32        = { config = "mips64-linux-gnuabin32";        } // platforms.gcc_mips64r2_n32;
>    mips64el-linux-gnuabin32      = { config = "mips64el-linux-gnuabin32";      } // platforms.gcc_mips64r2_n32;

Gcc does not know about this? https://hercules-ci.com/accounts/github/nix-community/derivations/%2Fnix%2Fstore%2F4ggih217yc0s4i7xs1wz3rdf1y71kj1c-mipsel-linux-gnu-stage-static-gcc-debug-10.3.0.drv/log?via-job=1df40d2a-d53d-4f4d-a872-9f43d9f87a85

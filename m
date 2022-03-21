From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Mon, 21 Mar 2022 07:23:37 +0000
Message-ID: <165020.rc830808432@nixpkgs.nixlore.dev>
In-Reply-To: <165020.rc830707494@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev> <165020.rc830707494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#discussion_r830808432
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -98,20 +98,14 @@ rec {
>    # can execute on 32bit chip
>    mips-linux-gnu                = { config = "mips-linux-gnu";                } // platforms.gcc_mips32r2_o32;
>    mipsel-linux-gnu              = { config = "mipsel-linux-gnu";              } // platforms.gcc_mips32r2_o32;
> -  mipsisa32r6-linux-gnu         = { config = "mipsisa32r6-linux-gnu";         } // platforms.gcc_mips32r6_o32;
> -  mipsisa32r6el-linux-gnu       = { config = "mipsisa32r6el-linux-gnu";       } // platforms.gcc_mips32r6_o32;

This target does not evaluate at all. I am strongly against keeping broken targets unless you can show me how this target can be used.

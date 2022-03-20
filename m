From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Sun, 20 Mar 2022 20:56:34 +0000
Message-ID: <165020.rc830672051@nixpkgs.nixlore.dev>
In-Reply-To: <165020.patch.73d4e5feb157@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev> <165020.patch.73d4e5feb157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#discussion_r830672051
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -98,20 +98,14 @@ rec {
>    # can execute on 32bit chip
>    mips-linux-gnu                = { config = "mips-linux-gnu";                } // platforms.gcc_mips32r2_o32;

These also don't build ... https://hercules-ci.com/github/nix-community/cross-toolchains.nix/jobs/76

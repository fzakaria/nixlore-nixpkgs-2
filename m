From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/platforms: Do not import examples.nix, it is not needed
Date: Fri, 15 Apr 2022 17:26:30 +0000
Message-ID: <168784.rc851393950@nixpkgs.nixlore.dev>
In-Reply-To: <168784.rc851365682@nixpkgs.nixlore.dev>
References: <168784@nixpkgs.nixlore.dev> <168784.rc851365682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168784#discussion_r851393950
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -500,7 +500,7 @@ rec {
>    # based on:
>    #   https://www.mail-archive.com/qemu-discuss@nongnu.org/msg05179.html
>    #   https://gmplib.org/~tege/qemu.html#mips64-debian
> -  mips64el-qemu-linux-gnuabi64 = (import ./examples).mips64el-linux-gnuabi64 // {
> +  mips64el-qemu-linux-gnuabi64 = (import ./examples.nix { inherit lib; }).mips64el-linux-gnuabi64 // {

applied your suggestion but i didn't test it other than `:p lib`

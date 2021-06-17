From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Thu, 17 Jun 2021 18:04:11 +0000
Message-ID: <125896.rc653816396@nixpkgs.nixlore.dev>
In-Reply-To: <125896.rc646974492@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev> <125896.rc646974492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#discussion_r653816396
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,68 +1,87 @@
> [...]
> -  luajitArchive = "LuaJIT-2.0.5.tar.gz";
> +  luajitRev = "9143e86498436892cb4316550be4d45b68a61224";
> +  luajitArchive = "LuaJIT-${luajitRev}.tar.gz";
>    luajitSrc = fetchurl {
> -    url    = "http://luajit.org/download/${luajitArchive}";
> -    sha256 = "0yg9q4q6v028bgh85317ykc9whgxgysp76qzaqgq55y6jy11yjw7";
> +    url = "https://github.com/LuaJIT/LuaJIT/archive/${luajitRev}.tar.gz";
> +    sha256 = "0kasmyk40ic4b9dwd4wixm0qk10l88ardrfimwmq36yc5dhnizmy";

Got this fixed in [`c49d9ad` (#125896)](https://github.com/NixOS/nixpkgs/pull/125896/commits/c49d9adc385ccff57ef020456f3700fe6878619d).

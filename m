From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup
Date: Thu, 17 Nov 2022 10:57:19 +0000
Message-ID: <201611.rc1025041558@nixpkgs.nixlore.dev>
In-Reply-To: <201611.rc1025024959@nixpkgs.nixlore.dev>
References: <201611@nixpkgs.nixlore.dev> <201611.rc1025024959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201611#discussion_r1025041558
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
> @@ -1,19 +1,16 @@
> [...]
> +, python3
>  , openssh
>  , nixosTests
> -, pythonOlder
>  }:
>  
> -buildPythonApplication rec{
> +python3.pkgs.buildPythonApplication rec{

but this is a application, not a library

@pasqui23 opinions?

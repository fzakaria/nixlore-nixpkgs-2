From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcoredbg: 2.0.0-895 -> 2.2.0-961
Date: Tue, 07 Mar 2023 10:27:37 +0000
Message-ID: <217815.rc1127654093@nixpkgs.nixlore.dev>
In-Reply-To: <217815.rc1127257318@nixpkgs.nixlore.dev>
References: <217815@nixpkgs.nixlore.dev> <217815.rc1127257318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217815#discussion_r1127654093
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -49,19 +47,32 @@ let
>      inherit pname version src dotnet-sdk;
>  
>      projectFile = "src/managed/ManagedPart.csproj";
> +    # nix run .#legacyPackages.x86_64-linux.netcoredbg.passthru.fetch-deps

added a simple updateScript, tested and seems to work ok

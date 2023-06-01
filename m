From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Thu, 01 Jun 2023 16:08:04 +0000
Message-ID: <234070.rc1213384034@nixpkgs.nixlore.dev>
In-Reply-To: <234070.rc1213023797@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.rc1213023797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1213384034
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -182,6 +182,20 @@ in lib.makeExtensible (self: {
>      sha256 = "sha256-hNHfvmb1bIWwqFT5nesQgwh4V0OlyZHxj5ZVSQbZ+p4=";
>    };
>  
> +  # The minimum Nix version supported by Nixpkgs

Good point, ideally we'd pin the first supported Nix version somehow. Don't want to go into that for now though, I applied this suggestion :)

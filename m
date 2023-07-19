From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nexus: add jvm package option
Date: Wed, 19 Jul 2023 11:17:32 +0000
Message-ID: <133092.rc1267929644@nixpkgs.nixlore.dev>
In-Reply-To: <133092.rc1267924705@nixpkgs.nixlore.dev>
References: <133092@nixpkgs.nixlore.dev> <133092.rc1267924705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133092#discussion_r1267929644
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
> @@ -19,6 +18,16 @@ in
>          description = "Package which runs Nexus3";
>        };
>  
> +      jdkPackage = mkOption {

Sorry, I missed that, thank you for pointing this out. I'll try to be more careful in the future.

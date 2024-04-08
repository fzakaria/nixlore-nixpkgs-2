From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Mon, 08 Apr 2024 07:44:57 +0000
Message-ID: <245527.rc1555366775@nixpkgs.nixlore.dev>
In-Reply-To: <245527.patch.b861ecbcd59a@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev> <245527.patch.b861ecbcd59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#discussion_r1555366775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4616,6 +4616,7 @@ with pkgs;
>    candle = libsForQt5.callPackage ../applications/misc/candle { };
>  
>    capstone = callPackage ../development/libraries/capstone { };
> +  capstone_4 = callPackage ../development/libraries/capstone/4.nix { };

The by-name check complains about this, but given that we already have capstone attr here, it would be weird to just move this one out.

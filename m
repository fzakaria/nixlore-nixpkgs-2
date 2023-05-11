From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Thu, 11 May 2023 22:51:53 +0000
Message-ID: <205954.rc1191759490@nixpkgs.nixlore.dev>
In-Reply-To: <205954.rc1191726876@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.rc1191726876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1191759490
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33912,8 +33912,6 @@ with pkgs;
>  
>    insync = callPackage ../applications/networking/insync { };
>  
> -  insync-v3 = libsForQt5.callPackage ../applications/networking/insync/v3.nix { };

Is it still good to keep this -v3 alias though? maybe time to deprecate it if there is no intention to keep maintaining multiple versions going forward?

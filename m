From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coreaction: init at 4.2.0
Date: Tue, 20 Jul 2021 21:48:11 +0000
Message-ID: <130820.rc673516394@nixpkgs.nixlore.dev>
In-Reply-To: <130820.patch.d70d682e9244@nixpkgs.nixlore.dev>
References: <130820@nixpkgs.nixlore.dev> <130820.patch.d70d682e9244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130820#discussion_r673516394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6361,6 +6361,8 @@ in
>  
>    libscrypt = callPackage ../development/libraries/libscrypt { };
>  
> +  libcsys = libsForQt5.callPackage ../development/libraries/libcsys { };

You are missing libcprime.

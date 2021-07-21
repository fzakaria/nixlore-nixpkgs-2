From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coreaction: init at 4.2.0
Date: Wed, 21 Jul 2021 04:16:33 +0000
Message-ID: <130820.rc673648323@nixpkgs.nixlore.dev>
In-Reply-To: <130820.rc673516394@nixpkgs.nixlore.dev>
References: <130820@nixpkgs.nixlore.dev> <130820.rc673516394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130820#discussion_r673648323
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6361,6 +6361,8 @@ in
>  
>    libscrypt = callPackage ../development/libraries/libscrypt { };
>  
> +  libcsys = libsForQt5.callPackage ../development/libraries/libcsys { };

libcprime There, I understand that you start these 2 PR at the same time and they will fall into the channel at one time. And everything will work

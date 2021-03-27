From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitflowers: init at 2.0
Date: Sat, 27 Mar 2021 23:59:02 +0000
Message-ID: <117846.rc602807345@nixpkgs.nixlore.dev>
In-Reply-To: <117846.rc602802954@nixpkgs.nixlore.dev>
References: <117846@nixpkgs.nixlore.dev> <117846.rc602802954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117846#discussion_r602807345
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3120,6 +3120,8 @@ in
>    birdfont = callPackage ../tools/misc/birdfont { };
>    xmlbird = callPackage ../tools/misc/birdfont/xmlbird.nix { stdenv = gccStdenv; };
>  
> +  bitflowers = libsForQt5.callPackage ../applications/blockchains/bitflowers/default.nix { };

The install instructions have both, so to be honest I'm not really sure.

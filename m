From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitflowers: init at 2.0
Date: Sat, 27 Mar 2021 23:06:27 +0000
Message-ID: <117846.rc602802954@nixpkgs.nixlore.dev>
In-Reply-To: <117846.patch.6b2ad760cdcf@nixpkgs.nixlore.dev>
References: <117846@nixpkgs.nixlore.dev> <117846.patch.6b2ad760cdcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117846#discussion_r602802954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3120,6 +3120,8 @@ in
>    birdfont = callPackage ../tools/misc/birdfont { };
>    xmlbird = callPackage ../tools/misc/birdfont/xmlbird.nix { stdenv = gccStdenv; };
>  
> +  bitflowers = libsForQt5.callPackage ../applications/blockchains/bitflowers/default.nix { };

Are you using qt4 or qt5? You are mixing right now.

From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 03:50:36 +0000
Message-ID: <213222.rc1090151938@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.935f37448282@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.935f37448282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090151938
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32129,7 +32144,7 @@ with pkgs;
>  
>    eiskaltdcpp = libsForQt5.callPackage ../applications/networking/p2p/eiskaltdcpp { };
>  
> -  qdirstat = libsForQt5.callPackage ../applications/misc/qdirstat {};
> +  qdirstat = libsForQt5.callPackage ../applications/misc/qdirstat { };

please avoid unrelated change it is bad for git diff (or do this in a separate commit so it can be in `.git-blame-ignore-revs`)

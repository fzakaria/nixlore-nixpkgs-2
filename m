From: "benjajaja" <benjajaja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pista: init at 0.1.5-unstable-2023-02-20
Date: Fri, 02 Sep 2022 09:19:24 +0000
Message-ID: <184768.rc961475400@nixpkgs.nixlore.dev>
In-Reply-To: <184768.rc950596721@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev> <184768.rc950596721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768#discussion_r961475400
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36275,4 +36275,6 @@ with pkgs;
>    swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
>  
>    swaysettings = callPackage ../applications/misc/swaysettings { };
> +
> +  pista = callPackage ../misc/pista { };

It doesn't seem to be alphabetically sorted or grouped :thinking:

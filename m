From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: init at 0.9.8-r11
Date: Thu, 06 May 2021 22:06:57 +0000
Message-ID: <121058.rc627795941@nixpkgs.nixlore.dev>
In-Reply-To: <121058.patch.0c6b4f2c75e5@nixpkgs.nixlore.dev>
References: <121058@nixpkgs.nixlore.dev> <121058.patch.0c6b4f2c75e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121058#discussion_r627795941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5955,6 +5955,8 @@ in
>  
>    libtorrent = callPackage ../tools/networking/p2p/libtorrent { };
>  
> +  jesec-libtorrent = callPackage ../tools/networking/p2p/jesec-libtorrent { };

Wouldn't
```suggestion
  libtorrent-jesec = callPackage ../tools/networking/p2p/libtorrent-jesec { };
```
make more sense given there is `libtorrent-rasterbar`? What was your reasoning behind the name?

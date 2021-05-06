From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: init at 0.9.8-r11
Date: Thu, 06 May 2021 22:47:28 +0000
Message-ID: <121058.rc627812515@nixpkgs.nixlore.dev>
In-Reply-To: <121058.rc627795941@nixpkgs.nixlore.dev>
References: <121058@nixpkgs.nixlore.dev> <121058.rc627795941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121058#discussion_r627812515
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

> I'll probably do the same for `jesec-rtorrent` as well, do you think that would be better for consistency purposes?

Yes, perfect.

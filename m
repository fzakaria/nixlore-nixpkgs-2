From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rtorrent update to master
Date: Thu, 21 Oct 2021 21:52:12 +0000
Message-ID: <142518.rc734070893@nixpkgs.nixlore.dev>
In-Reply-To: <142518.patch.3199dc10b71f@nixpkgs.nixlore.dev>
References: <142518@nixpkgs.nixlore.dev> <142518.patch.3199dc10b71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142518#discussion_r734070893
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7164,9 +7164,17 @@ with pkgs;
>  
>    libnids = callPackage ../tools/networking/libnids { };
>  
> -  libtorrent = callPackage ../tools/networking/p2p/libtorrent { };

On second thought, I don't agree with the removal of the libtorrent packages, honestly. This would stop people from including these libraries in new applications that may exist in the future; in my opinion, they're separate libraries for a reason.

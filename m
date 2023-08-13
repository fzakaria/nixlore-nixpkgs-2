From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leafnode: 20121101 -> 20140727; leafnode1: init at 1.12
Date: Sun, 13 Aug 2023 03:20:57 +0000
Message-ID: <248394.rc1292628825@nixpkgs.nixlore.dev>
In-Reply-To: <248394.patch.a669f5cf8e98@nixpkgs.nixlore.dev>
References: <248394@nixpkgs.nixlore.dev> <248394.patch.a669f5cf8e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248394#discussion_r1292628825
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26367,6 +26367,8 @@ with pkgs;
>  
>    leafnode = callPackage ../servers/news/leafnode { };
>  
> +  leafnode1 = callPackage ../servers/news/leafnode1 { };

Put this in `leafnode/1.nix`

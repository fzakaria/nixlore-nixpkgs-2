From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Sun, 12 Mar 2023 14:51:56 +0000
Message-ID: <206983.rc1133269187@nixpkgs.nixlore.dev>
In-Reply-To: <206983.rc1086868974@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev> <206983.rc1086868974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#discussion_r1133269187
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -18,26 +18,20 @@ let
> [...]
> -      # fix compatibility ith django 4.1
> -      (fetchpatch {
> -        url = "https://github.com/netbox-community/netbox/pull/10341/commits/ce6bf9e5c1bc08edc80f6ea1e55cf1318ae6e14b.patch";
> -        sha256 = "sha256-aCPQp6k7Zwga29euASAd+f13hIcZnIUu3RPAzNPqgxc=";
> -      })
>      ];
>  
>      propagatedBuildInputs = with py.pkgs; [

You mean `passthru.tests.netbox`? It should be already there, the tests only were expanded.

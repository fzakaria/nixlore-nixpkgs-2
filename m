From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Mon, 03 Jul 2023 00:46:26 +0000
Message-ID: <237651.rc1249955811@nixpkgs.nixlore.dev>
In-Reply-To: <237651.rc1249661722@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.rc1249661722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1249955811
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1783,6 +1783,8 @@ with pkgs;
>  
>    sitespeed-io = callPackage ../tools/networking/sitespeed-io { };
>  
> +  slipstream = callPackage ../tools/games/slipstream { };

I was considering this too, but is it really necessary? I've tested Slipstream and it's both unmaintained and only works with jdk8. Or is it just a general pattern that's good to follow? I was under the impression it was mainly used for having multiple versions of a package (i.e. `something` and `something-qt`). Sorry if my questions are stupid, I hope it's okay to ask! :)

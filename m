From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 09:48:40 +0000
Message-ID: <208376.rc1063286224@nixpkgs.nixlore.dev>
In-Reply-To: <208376.rc1063286044@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.rc1063286044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1063286224
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27744,6 +27744,8 @@ with pkgs;
>  
>    av-98 = callPackage ../applications/networking/browsers/av-98 { };
>  
> +  avalanchego = callPackage ../applications/networking/avalanchego {};

Pass IOKit as argument.

From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove Ruby 2.5
Date: Tue, 02 Feb 2021 18:49:31 +0000
Message-ID: <111662.rc568847886@nixpkgs.nixlore.dev>
In-Reply-To: <111662.rc568742417@nixpkgs.nixlore.dev>
References: <111662@nixpkgs.nixlore.dev> <111662.rc568742417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111662#discussion_r568847886
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7399,8 +7399,7 @@ in
>  
>    redir = callPackage ../tools/networking/redir { };
>  
> -  # failed to build websocket-driver gem with ruby 2.6, so sticking to 2.5 for now

The package did build successfully for me on darwin.  I don't know about the nixos tests; I'm not even sure how best I should run those.

From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gron: 0.6.0 -> 0.6.1
Date: Thu, 11 Feb 2021 16:17:23 +0000
Message-ID: <112791.rc574633785@nixpkgs.nixlore.dev>
In-Reply-To: <112791.rc574632263@nixpkgs.nixlore.dev>
References: <112791@nixpkgs.nixlore.dev> <112791.rc574632263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112791#discussion_r574633785
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gron/default.nix b/pkgs/development/tools/gron/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoPackage rec {

I tried and it has some dependency problem, so since it's a minor version and the declared dependencies are exactly the same as the previous version I just bumped the version for now.

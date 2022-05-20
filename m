From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: mark x86_64-darwin broken
Date: Fri, 20 May 2022 20:53:41 +0000
Message-ID: <173793.rc878539280@nixpkgs.nixlore.dev>
In-Reply-To: <173793.rc878537764@nixpkgs.nixlore.dev>
References: <173793@nixpkgs.nixlore.dev> <173793.rc878537764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173793#discussion_r878539280
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trivy/default.nix b/pkgs/tools/admin/trivy/default.nix
> @@ -20,16 +18,13 @@ buildGoModule rec {
>  
>    excludedPackages = "misc";
>  
> -  buildInputs = lib.optionals (stdenv.isDarwin && stdenv.isx86_64)
> -    [ CoreFoundation Security ];

This was my attempted fix that did nothing and was merged too early

This isnt a rust project :)

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: mark x86_64-darwin broken
Date: Fri, 20 May 2022 20:50:38 +0000
Message-ID: <173793.rc878537764@nixpkgs.nixlore.dev>
In-Reply-To: <173793.patch.7c0dd3ff5bbe@nixpkgs.nixlore.dev>
References: <173793@nixpkgs.nixlore.dev> <173793.patch.7c0dd3ff5bbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173793#discussion_r878537764
X-GitHub-Login: SuperSandro2000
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

Please leave this in. It is very likely that we still need it.

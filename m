From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: 0.11.91 -> 0.12.3
Date: Thu, 26 Nov 2020 02:07:56 +0000
Message-ID: <102061.rc530733094@nixpkgs.nixlore.dev>
In-Reply-To: <102061.patch.5c87a6b8ea7e@nixpkgs.nixlore.dev>
References: <102061@nixpkgs.nixlore.dev> <102061.patch.5c87a6b8ea7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102061#discussion_r530733094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
> @@ -34,18 +35,14 @@ buildGoPackage rec {
>      (  optional sqliteSupport "sqlite"
>      ++ optional pamSupport "pam");
>  
> -  outputs = [ "out" "data" ];
> +  outputs = [ "out" ];

IIRC this is the default and does not need to be defined but please test.

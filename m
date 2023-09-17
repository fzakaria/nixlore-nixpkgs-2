From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: expose config.h used in the build
Date: Sun, 17 Sep 2023 13:03:46 +0000
Message-ID: <252235.rc1328091702@nixpkgs.nixlore.dev>
In-Reply-To: <252235.rc1309571485@nixpkgs.nixlore.dev>
References: <252235@nixpkgs.nixlore.dev> <252235.rc1309571485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252235#discussion_r1328091702
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
>      ./0007-Fix-link-args-on-darwin.patch
>    ];
>  
> -  outputs = [ "out" "dev" ];
> +  outputs = [ "out" "dev" "config-header" ];

ok then

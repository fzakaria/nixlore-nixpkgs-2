From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioshelly: 0.6.4 -> 1.0.0
Date: Tue, 14 Sep 2021 00:15:41 +0000
Message-ID: <137355.rc707812656@nixpkgs.nixlore.dev>
In-Reply-To: <137355.patch.36448b20532b@nixpkgs.nixlore.dev>
References: <137355@nixpkgs.nixlore.dev> <137355.patch.36448b20532b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137355#discussion_r707812656
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "home-assistant-libs";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-QRCqkaKhPQQjNt9mw8nlTB5YKLmIZbXfrxarb3Ksr5k=";
> +    sha256 = "sha256-6CN2bY/dxOqCvL7a8BpVUOu5WL1WKMs9vK5q27Tvaqc=";

`sha256 =` could be replaced with `hash =` here, which I believe is preferable (https://nixos.wiki/wiki/Nix_Hash#Usage).

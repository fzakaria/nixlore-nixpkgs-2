From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] squid: 4.13 -> 4.14
Date: Sat, 03 Apr 2021 23:30:31 +0000
Message-ID: <118440.rc606722793@nixpkgs.nixlore.dev>
In-Reply-To: <118440.patch.299b3fe31483@nixpkgs.nixlore.dev>
References: <118440@nixpkgs.nixlore.dev> <118440.patch.299b3fe31483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118440#discussion_r606722793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/squid/default.nix b/pkgs/servers/squid/default.nix
> @@ -4,11 +4,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "http://www.squid-cache.org/Versions/v4/${pname}-${version}.tar.xz";
> -    sha256 = "1q1ywpic6s7dfjj3cwzcfgscc4zq0aih462gyas7j1z683ss14b8";
> +    sha256 = "sha256-8Ql9qmQ0iXwVm8EAl4tRNHwDOQQWEIRdCvoSgVFyn/w=";
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];

That still works in 20.09, right?

Edit: ofborg thinks yes.

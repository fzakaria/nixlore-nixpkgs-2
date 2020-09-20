From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Sun, 20 Sep 2020 01:47:54 +0000
Message-ID: <96987.rc491640680@nixpkgs.nixlore.dev>
In-Reply-To: <96987.rc482744659@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev> <96987.rc482744659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#discussion_r491640680
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
> @@ -1,23 +1,24 @@
> [...]
> +    sha256 = "03w0s99y3zibi5fnvn8lk92dggfgrr0mz5255745jfbz28b2d5y7";
>    };
>  
>    outputs = [ "out" "dev" ];
>  
> -  propagatedBuildInputs = [audiofile libtiff];
> +  nativeBuildInputs = [ autoreconfHook ];
> +  propagatedBuildInputs = [ audiofile libtiff ];

which one do you mean? `native` or `propagated`?

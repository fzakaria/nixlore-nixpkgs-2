From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeak: 4.10.2.2614 -> 5.3-19459
Date: Sat, 28 Aug 2021 06:04:32 +0000
Message-ID: <133310.rc697815549@nixpkgs.nixlore.dev>
In-Reply-To: <133310.rc695842056@nixpkgs.nixlore.dev>
References: <133310@nixpkgs.nixlore.dev> <133310.rc695842056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133310#discussion_r697815549
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -1,31 +1,191 @@
> [...]
> +    hash = nullableOr args.squeakSourcesHash or null
> +      "sha256-ZViZ1VgI32LwLTEyw7utp8oaAK3UmCNJnHqsGm1IKYE=";
>    };
>  
> -  buildInputs = [ coreutils dbus freetype glib gnused libpthreadstubs
> -    pango libpulseaudio which ];
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  vmBuild = "linux64x64";

It should. I wish all hosts shared a unified build entry point.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Thu, 31 Mar 2022 11:22:00 +0000
Message-ID: <166504.rc839493592@nixpkgs.nixlore.dev>
In-Reply-To: <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
References: <166504@nixpkgs.nixlore.dev> <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166504#discussion_r839493592
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/distcc/default.nix b/pkgs/development/tools/misc/distcc/default.nix
> @@ -18,7 +18,7 @@ let
>      };
>  
>    nativeBuildInputs = [ pkg-config ];
> -    buildInputs = [popt avahi pkg-config python3 gtk3 autoconf automake which procps libiberty_static];
> +    buildInputs = [popt avahi python3 gtk3 autoconf automake which procps libiberty_static];

`autoconf automake which`

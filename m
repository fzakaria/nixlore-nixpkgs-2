From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distcc: 2016-02-24 -> 2021-03-11
Date: Thu, 06 May 2021 07:32:27 +0000
Message-ID: <121890.rc627154561@nixpkgs.nixlore.dev>
In-Reply-To: <121890.rc627150308@nixpkgs.nixlore.dev>
References: <121890@nixpkgs.nixlore.dev> <121890.rc627150308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121890#discussion_r627154561
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/distcc/default.nix b/pkgs/development/tools/misc/distcc/default.nix
> @@ -7,18 +7,18 @@
> [...]
> -      sha256 = "1vj31wcdas8wy52hy6749mlrca9v6ynycdiigx5ay8pnya9z73c6";
> +      rev = "de21b1a43737fbcf47967a706dab4c60521dbbb1";
> +      sha256 = "0zjba1090awxkmgifr9jnjkxf41zhzc4f6mrnbayn3v6s77ca9x4";
>      };
>  
>    nativeBuildInputs = [ pkg-config ];
> -    buildInputs = [popt avahi pkg-config python3 gtk2 autoconf automake which procps libiberty_static];
> +    buildInputs = [popt avahi pkg-config python3 gtk3 autoconf automake which procps libiberty_static];

thanks!
(the joys of blindly porting an overlay...)

From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Sat, 17 Apr 2021 09:42:13 +0000
Message-ID: <119454.rc615234081@nixpkgs.nixlore.dev>
In-Reply-To: <119454.rc615006041@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.rc615006041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r615234081
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -453,6 +461,11 @@ in
>        pcre
>        xorg.libpthreadstubs
>        xorg.libXdmcp
> +    ] ++ lib.optionals stdenv.isDarwin [ darwin.DarwinTools ];
> +    buildInputs = [ libdatrie libthai ] ++ lib.optionals stdenv.isLinux [

Fixed.

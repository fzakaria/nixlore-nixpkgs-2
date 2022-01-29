From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrot: 1.5 -> 1.7
Date: Sat, 29 Jan 2022 18:24:47 +0000
Message-ID: <157288.rc795081329@nixpkgs.nixlore.dev>
In-Reply-To: <157288.rc795077960@nixpkgs.nixlore.dev>
References: <157288@nixpkgs.nixlore.dev> <157288.rc795077960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157288#discussion_r795081329
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/scrot/default.nix b/pkgs/tools/graphics/scrot/default.nix
> @@ -1,19 +1,20 @@
> [...]
> -    sha256 = "sha256-4vguodLnCj0sOBLM4oJXTfX1p8hIo3WTwIuViPtZxHQ=";
> +    sha256 = "sha256-oVmEPkEK1xDcIRUQjCp6CKf+aKnnVe3L7aRTdSsCmmY=";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook autoconf-archive ];
> -  buildInputs = [ giblib xlibsWrapper libXfixes libXcursor libXcomposite ];
> +  nativeBuildInputs = [ autoreconfHook autoconf-archive pkg-config ];
> +  buildInputs = [ giblib xlibsWrapper libXfixes libXcursor libXcomposite gettext libtool intltool gtk-doc libbsd ];

Dankeschön!

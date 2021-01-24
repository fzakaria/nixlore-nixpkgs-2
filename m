From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sun, 24 Jan 2021 17:30:37 +0000
Message-ID: <92782.rc563323872@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc563307338@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc563307338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r563323872
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-DWITH_STATIC_LIBRARIES=YES"
> +    "-DWITH_DOCS=NO"
> +  ];
> +
> +  buildPhase = ''
> +    cd lib
> +    make install
> +  '';

I hope my solution is approximately what you had in mind.

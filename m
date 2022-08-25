From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Thu, 25 Aug 2022 14:58:14 +0000
Message-ID: <181543.rc955078676@nixpkgs.nixlore.dev>
In-Reply-To: <181543.rc954587314@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev> <181543.rc954587314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#discussion_r955078676
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/conserver/default.nix b/pkgs/tools/misc/conserver/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      sha256 = "sha256:1dy8r9z7rv8512fl0rk5gi1vl02hnh7x0i6flvpcc13h6r6fhxyc";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  buildInputs = [ ]
> +    ++ lib.optionals (freeipmiSupport) [ freeipmi ]

Ah thank you

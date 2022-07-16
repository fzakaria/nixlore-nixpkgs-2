From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Sat, 16 Jul 2022 22:18:14 +0000
Message-ID: <181261.rc922726649@nixpkgs.nixlore.dev>
In-Reply-To: <181261.rc922230215@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev> <181261.rc922230215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#discussion_r922726649
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adcli/default.nix b/pkgs/os-specific/linux/adcli/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +
> +  buildInputs = [ openldap libkrb5 libxslt cyrus_sasl util-linux ];
> +
> +  configureFlags = [ "--disable-doc" "--disable-debug" ];

@SuperSandro2000 Hey, Ive made some changes to use the pre packaged docbook files. However, one of the XML files refers to an external DTD. I tried playing around with it but I can't seem to get it to work. Please can you help?

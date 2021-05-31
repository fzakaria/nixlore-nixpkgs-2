From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charge-lnd: init at 0.1.2
Date: Mon, 31 May 2021 10:33:38 +0000
Message-ID: <124436.rc642390785@nixpkgs.nixlore.dev>
In-Reply-To: <124436.rc642386673@nixpkgs.nixlore.dev>
References: <124436@nixpkgs.nixlore.dev> <124436.rc642386673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124436#discussion_r642390785
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/charge-lnd/default.nix b/pkgs/applications/blockchains/charge-lnd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    protobuf
> +    six
> +    termcolor
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/doc
> +    cp README.md charge.config.example $out/share/doc

Ah right, didn't realize this, fixed.

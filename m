From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspy: init at 7.0-rc2
Date: Tue, 23 Jun 2020 22:33:05 +0000
Message-ID: <91255.rc444544900@nixpkgs.nixlore.dev>
In-Reply-To: <91255.rc443264434@nixpkgs.nixlore.dev>
References: <91255@nixpkgs.nixlore.dev> <91255.rc443264434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91255#discussion_r444544900
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspy/default.nix b/pkgs/development/tools/ilspy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    curl
> +    lttng-ust
> +    gtk3
> +    openssl.out
> +    icu
> +  ];
> +in
> +stdenv.mkDerivation rec {

Done in https://github.com/NixOS/nixpkgs/pull/91255/commits/e85a1c107dc636a4f508ad13ac78f20121fbd13d

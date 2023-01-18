From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datovka 4.15.6 -> 4.21.1
Date: Wed, 18 Jan 2023 13:59:09 +0000
Message-ID: <211387.rc1073570532@nixpkgs.nixlore.dev>
In-Reply-To: <211387.patch.ab4f0e71e8a8@nixpkgs.nixlore.dev>
References: <211387@nixpkgs.nixlore.dev> <211387.patch.ab4f0e71e8a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211387#discussion_r1073570532
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatovka/default.nix b/pkgs/development/libraries/libdatovka/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  buildInputs = [ pkg-config autoreconfHook expat gpgme libgcrypt libxml2 libxslt gnutls curl docbook_xsl ];
> +
> +  meta = with lib; {
> +    description = "Client library for accessing SOAP services of Czech government-provided Databox infomation system";
> +    homepage = "https://gitlab.nic.cz/datovka/libdatovka";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

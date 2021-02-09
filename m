From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: init at 0.1, add service module
Date: Tue, 09 Feb 2021 00:21:25 +0000
Message-ID: <97972.rc572470712@nixpkgs.nixlore.dev>
In-Reply-To: <97972.rc572468929@nixpkgs.nixlore.dev>
References: <97972@nixpkgs.nixlore.dev> <97972.rc572468929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97972#discussion_r572470712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pkg-config
> +    meson
> +    ninja
> +    gettext
> +    gtk-doc
> +    docbook-xsl-nons
> +    docbook_xml_dtd_412
> +    libxml2

`libxml2` contains `xmllint`, which is sometimes used for validating DocBook documents. Should be probably commented, though.

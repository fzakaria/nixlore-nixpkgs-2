From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realmd: init at 0.17.0
Date: Sat, 16 Jul 2022 15:52:44 +0000
Message-ID: <128464.rc922694071@nixpkgs.nixlore.dev>
In-Reply-To: <128464.rc915950228@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev> <128464.rc915950228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464#discussion_r922694071
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +, libxslt
> +, openldap
> +, pkg-config
> +, polkit
> +, systemd
> +, xmlto
> +}:
> +# doc-related (--disable-doc): docbook_xml_dtd_412 docbook_xml_dtd_42 docbook_xml_dtd_43 docbook_xsl libxslt xmlto

This was basically just WIP, as building the docs pulled in a huge amount of dependencies and I thought about disabling docs later using `--disable-doc`.

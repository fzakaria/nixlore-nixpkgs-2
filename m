From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxsession: init at 0.5.5
Date: Sat, 25 Jul 2020 19:03:07 +0000
Message-ID: <93645.rc460434157@nixpkgs.nixlore.dev>
In-Reply-To: <93645.patch.5f5165350cb3@nixpkgs.nixlore.dev>
References: <93645@nixpkgs.nixlore.dev> <93645.patch.5f5165350cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93645#discussion_r460434157
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxsession/default.nix b/pkgs/desktops/lxde/core/lxsession/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    "--with-xml-catalog=${docbook_xml_dtd_412}/xml/dtd/docbook/catalog.xml"
> +  ];
> +
> +  preConfigure = "./autogen.sh";
> +
> +  meta = with lib; {
> +    description = "Classic LXDE session manager";
> +    license = licenses.gpl2;

`licenses.gpl2` is deprecated, see https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206.

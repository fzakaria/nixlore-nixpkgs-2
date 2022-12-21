From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 21 Dec 2022 22:14:40 +0000
Message-ID: <207115.rc1054882834@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1054882834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    six ldap dns netaddr netifaces gssapi dogtag-pki pyasn1 pyhbac cffi lxml
> +    dbus-python cryptography memcached qrcode pyusb yubico setuptools jinja2
> +    augeas samba
> +  ];
> +in
> +stdenv.mkDerivation rec {
> +  inherit name;
> +  inherit version;

```suggestion
  pname = "freeipa";
  version = "4.10.1";
```

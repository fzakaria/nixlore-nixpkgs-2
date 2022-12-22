From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 22 Dec 2022 03:05:06 +0000
Message-ID: <207115.rc1055043929@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1054879361@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1054879361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1055043929
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19180,6 +19183,18 @@ with pkgs;
> [...]
>  
> +  freeipa = callPackage ../os-specific/linux/freeipa {
> +    kerberos = krb5.override {
> +      enableSystemVerto = true;
> +    };
> +    sasl = cyrus_sasl;
> +    pyhbac = sssd;
> +    dirsrv = _389-ds-base;

Yup. Removed.

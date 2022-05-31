From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 31 May 2022 22:25:31 +0000
Message-ID: <175649.rc886175862@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.238a6053c43f@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.238a6053c43f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r886175862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -66,19 +66,18 @@ _multioutConfig() {
> [...]
> +        --libdir="${!outputLib}"/lib --libexecdir="${!outputLib}"/libexec \
> +        --localedir="${!outputLib}"/share/locale
> +
> +    _prepend installFlags \
> +        pkgconfigdir="${!outputDev}"/lib/pkgconfig \
> +        m4datadir="${!outputDev}"/share/aclocal aclocaldir="${!outputDev}"/share/aclocal
> +
>  }

```suggestion
}
```

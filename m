From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Sun, 17 Jul 2022 02:07:35 +0000
Message-ID: <181261.rc922759042@nixpkgs.nixlore.dev>
In-Reply-To: <181261.patch.dd927c3f52aa@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev> <181261.patch.dd927c3f52aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#discussion_r922759042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adcli/default.nix b/pkgs/os-specific/linux/adcli/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, libkrb5
> +, libxslt
> +, autoreconfHook
> +, pkg-config
> +, cyrus_sasl
> +, util-linux
> +, xmlto
> +, docbook_xsl }:

```suggestion
, docbook_xsl
}:
```

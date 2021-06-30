From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realmd: init at 0.17.0
Date: Wed, 30 Jun 2021 00:06:12 +0000
Message-ID: <128464.rc661041431@nixpkgs.nixlore.dev>
In-Reply-To: <128464.patch.2fa36747513a@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev> <128464.patch.2fa36747513a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464#discussion_r661041431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    libkrb5
> +    libtool
> +    libxslt
> +    openldap
> +    pkg-config
> +    polkit
> +    systemd
> +    xmlto

```suggestion
    pkg-config

  buildInputs = [
    glib
    intltool
    libkrb5
    libxslt
    openldap
    polkit
    systemd
    xmlto
  ];
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Thu, 06 Jul 2023 20:42:35 +0000
Message-ID: <238378.rc1254898475@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.b02e3765e7fc@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.b02e3765e7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1254898475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hfst/default.nix b/pkgs/development/libraries/hfst/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    autoconf
> +    automake
> +    autoreconfHook
> +    bison
> +    flex
> +    libtool
> +    pkg-config
> +    swig

```suggestion
    autoreconfHook
    bison
    flex
    pkg-config
    swig
```
those are included in autoreconfHook

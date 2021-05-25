From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Tue, 25 May 2021 12:53:39 +0000
Message-ID: <124210.rc638759050@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642031@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r638759050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    ]
> +    ++ optional (!userSupport) "-DNO_USER_SUPPORT"
> +    ++ optional (!dirIndexSupport) "-DNO_DIRINDEX_SUPPORT"
> +    ++ optional (!dynamicContentSupport) "-DNO_DYNAMIC_CONTENT"
> +    ++ optional (!luaSupport) "-DNO_LUA_SUPPORT"
> +    ++ optional (!sslSupport) "-DNO_SSL_SUPPORT"
> +    ++ optional (!cgiSupport) "-DNO_CGIBIN_SUPPORT"
> +    ++ optional (htpasswdSupport) "-DDO_HTPASSWD";

nixpkgs-fmt does not enforce styling. It will happily accept both variants.

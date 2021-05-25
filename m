From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Tue, 25 May 2021 11:55:25 +0000
Message-ID: <124210.rc638717906@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642031@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r638717906
X-GitHub-Login: liclac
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

While I don't entirely disagree with this, `nixpkgs-fmt` does. Do you use a different formatting tool?

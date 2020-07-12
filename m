From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkcut: init at 2.1.1
Date: Sun, 12 Jul 2020 11:20:08 +0000
Message-ID: <92990.rc453303231@nixpkgs.nixlore.dev>
In-Reply-To: <92990.rc453301325@nixpkgs.nixlore.dev>
References: <92990@nixpkgs.nixlore.dev> <92990.rc453301325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92990#discussion_r453303231
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enaml/default.nix b/pkgs/development/python-modules/enaml/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    qtpy
> +    sip
> +    cppy
> +    bytecode
> +  ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/frmdstryr/enaml;

Ah and could you quote all URLs? Unquoted URLs are deprecated and therefore discouraged: [RFC0045](https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md)

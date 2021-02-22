From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Mon, 22 Feb 2021 18:03:22 +0000
Message-ID: <113994.rc580466071@nixpkgs.nixlore.dev>
In-Reply-To: <113994.rc580438600@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.rc580438600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r580466071
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    singledispatch
> +    sqlalchemy
> +    tornado
> +    unidecode
> +    Wand
> +  ];
> +
> +  doCheck = false;

Actually, it's my mistake. I disabled them while writing the derivation and forgot to enable them back. Will do.

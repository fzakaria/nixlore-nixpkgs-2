From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listmonk: init at 2.2.0
Date: Sat, 06 Aug 2022 18:07:22 +0000
Message-ID: <185320.rc939557351@nixpkgs.nixlore.dev>
In-Reply-To: <185320.rc939555210@nixpkgs.nixlore.dev>
References: <185320@nixpkgs.nixlore.dev> <185320.rc939555210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185320#discussion_r939557351
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/default.nix b/pkgs/servers/mail/listmonk/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "schema.sql"
> +    "queries.sql"
> +    "static/public:/public"
> +    "static/email-templates"
> +    "${frontend}:/admin"
> +    "i18n:/i18n"
> +  ];
> +  putIntoBinary = mapping: ''

Done.

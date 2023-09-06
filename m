From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Wed, 06 Sep 2023 20:30:45 +0000
Message-ID: <229201.rc1317800523@nixpkgs.nixlore.dev>
In-Reply-To: <229201.rc1299650913@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev> <229201.rc1299650913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#discussion_r1317800523
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -248,6 +248,7 @@ in {
>              # setup
>              ${cfg.package}/createdb.sh
>              ${cfg.package}/migrate.sh
> +            ${cfg.package}/bin/plausible eval '(Plausible.Release.prepare() ; Plausible.Auth.create_user("$ADMIN_USER_NAME", "$ADMIN_USER_EMAIL", "$ADMIN_USER_PWD"))'

@kirillrdy where? do you mean I shouldn't be using single quotes at all? Or is there a misplaced one I can't see and am blind to? Thanks.

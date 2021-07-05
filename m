From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:12:06 +0000
Message-ID: <128986.rc664141063@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.1ead8774f925@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.1ead8774f925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664141063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    flask_sqlalchemy
> +    flask_wtf
> +    flask-compress
> +    passlib
> +    pytz
> +    simplejson
> +    six
> +    (lib.hiPrio speaklater3)

Why does this need to be hiPrio?

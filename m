From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 11 Apr 2021 14:58:56 +0000
Message-ID: <119132.rc611201139@nixpkgs.nixlore.dev>
In-Reply-To: <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.patch.8c32950d01c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611201139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,353 @@
> [...]
> +      wantedBy = [ "mobilizon.service" ];
> +
> +      # Taken from here:
> +      # https://framagit.org/framasoft/mobilizon/-/blob/1.1.0/priv/templates/setup_db.eex
> +      script =
> +        let
> +          pgSu =
> +            "${pkgs.util-linux}/bin/runuser -u ${config.services.postgresql.superUser}";

```suggestion
          pgSu = "${pkgs.util-linux}/bin/runuser -u ${config.services.postgresql.superUser}";
```

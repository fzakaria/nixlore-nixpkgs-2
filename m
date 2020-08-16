From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/3dslicer binary
Date: Sun, 16 Aug 2020 00:10:32 +0000
Message-ID: <95514.rc471046648@nixpkgs.nixlore.dev>
In-Reply-To: <95514.patch.b39659fa5802@nixpkgs.nixlore.dev>
References: <95514@nixpkgs.nixlore.dev> <95514.patch.b39659fa5802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95514#discussion_r471046648
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/5.6.x.nix b/pkgs/servers/sql/mysql/5.6.x.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = http://www.mysql.com/;
> +    description = "The world's most popular open source database"; };
> +};
> +
> +in x // { lib = x; }

generally this isn't needed, `lib.getLib <drv>` will do this logic for us
